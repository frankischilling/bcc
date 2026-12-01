/* Translate 16-bit B addresses to host storage. Host mode uses native pointers. */
#ifndef BCC_BTARGET_H
#define BCC_BTARGET_H

#if WORD_BITS == 16
typedef struct {
    uintptr_t host;
    size_t words;
    size_t bytes;
    unsigned base;
    size_t frame;
} b_target_region;

#ifdef B_TARGET_DEFINE
#ifndef B_TARGET_STORAGE
#define B_TARGET_STORAGE
#endif
B_TARGET_STORAGE b_target_region __b_regions[65536];
B_TARGET_STORAGE unsigned char *__b_addresses[65536];
B_TARGET_STORAGE size_t __b_region_count;
B_TARGET_STORAGE size_t __b_frame_serial, __b_current_frame;
#else
extern b_target_region __b_regions[65536];
extern unsigned char *__b_addresses[65536];
extern size_t __b_region_count;
extern size_t __b_frame_serial, __b_current_frame;
#endif

static inline void __b_address_error(const char *reason) {
    fprintf(stderr, "bcc: 16-bit address space: %s\n", reason);
    exit(1);
}

static inline word __b_target_ptr(const void *pointer, size_t bytes, size_t frame) {
    uintptr_t host = (uintptr_t)pointer;
    const unsigned units = B_BYTEPTR ? 2 : 1;
    if (!pointer) return 0;
    if (bytes > 65535U / units * sizeof(word)) __b_address_error("object is too large");
    size_t words = (bytes + sizeof(word) - 1) / sizeof(word);
    if (!words) words = 1;
    for (size_t i = 0; i < __b_region_count; i++) {
        b_target_region *r = &__b_regions[i];
        if (r->words && host >= r->host && host - r->host < r->bytes) {
            size_t offset = host - r->host;
            if (offset % sizeof(word) >= units)
                __b_address_error("pointer into host word padding");
            if (words > r->words - offset / sizeof(word))
                __b_address_error("overlapping storage registration");
            return WVAL(r->base + (offset / sizeof(word)) * units + offset % sizeof(word));
        }
    }
    unsigned count = (unsigned)words * units;
    /* Each mapped word starts on a word boundary in either pointer mode. */
    unsigned base = units, run = 0;
    for (unsigned address = units; address < 65536; address++) {
        if (__b_addresses[address]) { run = 0; base = address + 1; }
        else if (++run == count) break;
    }
    if (run != count) __b_address_error("storage exhausted");
    size_t index;
    for (index = 0; index < __b_region_count; index++)
        if (!__b_regions[index].words) break;
    if (index == __b_region_count) __b_region_count++;
    __b_regions[index] = (b_target_region){host, words, bytes, base, frame};
    for (unsigned i = 0; i < count; i++)
        __b_addresses[base + i] = (unsigned char*)pointer + (i / units) * sizeof(word) + i % units;
    return WVAL(base);
}

static inline void *__b_target_cptr(word pointer) {
    unsigned address = (unsigned)((uword)pointer & 0xffffU);
    if (!address) return NULL;
    if (!__b_addresses[address]) __b_address_error("invalid address");
    return __b_addresses[address];
}

/* Check the entire translated word range before a system call touches it. */
static inline int __b_target_words_mapped(word pointer, size_t words) {
    const unsigned units = B_BYTEPTR ? 2 : 1;
    unsigned address = (uint16_t)pointer;
    if (!words) return 1;
    if (!address || words > (65536U - address) / units) return 0;
    while (words) {
        size_t available = 0;
        for (size_t i = 0; i < __b_region_count; i++) {
            const b_target_region *r = &__b_regions[i];
            if (!r->words || address < r->base) continue;
            unsigned offset = address - r->base;
            if (offset / units >= r->words) continue;
            if (offset % units) return 0;
            /* A function registration or partial host cell is not a data word. */
            size_t complete = r->bytes / sizeof(word);
            if (offset / units >= complete) return 0;
            available = complete - offset / units;
            break;
        }
        if (!available) return 0;
        if (words <= available) return 1;
        words -= available;
        address += (unsigned)available * units;
    }
    return 1;
}

static inline word *__b_target_word_pointer(word address) {
    if (!__b_target_words_mapped(address, 1))
        __b_address_error("invalid word address");
    return (word *)__b_target_cptr(address);
}

static inline void __b_target_forget(void *pointer) {
    const unsigned units = B_BYTEPTR ? 2 : 1;
    for (size_t i = 0; i < __b_region_count; i++) {
        b_target_region *r = &__b_regions[i];
        if (r->words && r->host == (uintptr_t)pointer) {
            for (size_t j = 0; j < r->words * units; j++)
                __b_addresses[r->base + j] = NULL;
            r->words = 0;
            return;
        }
    }
}

typedef struct { size_t id, parent; } b_target_frame;
static inline b_target_frame __b_target_enter(void) {
    b_target_frame frame = {++__b_frame_serial, __b_current_frame};
    __b_current_frame = frame.id;
    return frame;
}

static inline void __b_target_leave(b_target_frame *frame) {
    for (size_t i = 0; i < __b_region_count; i++)
        if (__b_regions[i].words && __b_regions[i].frame == frame->id)
            __b_target_forget((void*)__b_regions[i].host);
    __b_current_frame = frame->parent;
}

#define B_FUNCTION(f) __b_target_ptr((const void*)(f), 1, 0)
#define B_FUNCTION_CPTR(f) __b_target_cptr(f)
#define B_FRAME b_target_frame __b_frame __attribute__((cleanup(__b_target_leave))) = __b_target_enter()
#define B_LOCAL_PTR_N(p,n) __b_target_ptr((p),(n),__b_current_frame)
#define B_PTR_N(p,n) __b_target_ptr((p),(n),0)
#define B_PTR(p) B_PTR_N((p),sizeof(word))
#define B_CPTR(p) __b_target_cptr(p)
#define B_DEREF(p) (*__b_target_word_pointer(p))
#define B_INDEX_ADDR(a,i) WADD((a),(uword)(i) * (B_BYTEPTR ? 2 : 1))
#define B_FORGET(p) __b_target_forget(p)
#else
#if B_BYTEPTR
#define B_PTR(p) ((word)(uword)(p))
#define B_CPTR(p) ((void*)(uword)(p))
#define B_INDEX_ADDR(a,i) ((word)((uword)(a) + (uword)(i) * sizeof(word)))
#else
#define B_PTR(p) ((word)((uword)(p) / sizeof(word)))
#define B_CPTR(p) ((void*)((uword)(p) * sizeof(word)))
#define B_INDEX_ADDR(a,i) ((word)((uword)(a) + (uword)(i)))
#endif
#define B_PTR_N(p,n) B_PTR(p)
#define B_DEREF(p) (*(word*)B_CPTR(p))
#define B_FORGET(p) ((void)(p))
#define B_LOCAL_PTR_N(p,n) B_PTR(p)
#define B_FUNCTION(f) ((word)(uword)(f))
#define B_FUNCTION_CPTR(f) ((void*)(uword)(f))
#define B_FRAME ((void)0)
#endif

#define B_ADDR(x) B_PTR(&(x))
#define B_INDEX(a,i) B_DEREF(B_INDEX_ADDR((a),(i)))
#define B_STR(s) B_PTR(s)
#define B_WORD_BYTES (WORD_BITS == 16 ? 2 : sizeof(word))

#if !B_BYTEPTR || WORD_BITS == 16
/* Find the host cell and bit offset for a packed B character. */
static inline word *__b_packed_cell(word base, word index, unsigned *shift) {
#if B_BYTEPTR
    uword byte = (uint16_t)WADD(base, index);
    *shift = (byte & 1) * 8;
    return __b_target_word_pointer((word)(byte & ~1U));
#else
    uword i = (uword)index;
    *shift = (unsigned)(i % B_WORD_BYTES) * 8;
    return &B_INDEX(base, i / B_WORD_BYTES);
#endif
}
#endif

static inline word __b_get_byte(word base, word index) {
#if B_BYTEPTR && WORD_BITS != 16
    return ((unsigned char*)B_CPTR(base))[index];
#else
    unsigned shift;
    word *cell = __b_packed_cell(base, index, &shift);
    return ((uword)*cell >> shift) & 255;
#endif
}

static inline word __b_set_byte(word base, word index, word value) {
#if B_BYTEPTR && WORD_BITS != 16
    ((unsigned char*)B_CPTR(base))[index] = (unsigned char)value;
#else
    unsigned shift;
    word *cell = __b_packed_cell(base, index, &shift);
    uword mask = (uword)255 << shift;
    uword bits = ((uword)*cell & ~mask) | (((uword)value << shift) & mask);
#if WORD_BITS == 16
    *cell = WVAL(bits);
#else
    *cell = (word)bits;
#endif
#endif
    return value;
}

/* A shift by the full word width discards every bit. Larger or negative
 * counts retain BCC's masked-count extension, outside the B72 guarantee. */
static inline word __b_word_shl(word a, word n) {
    if ((uword)n == (uword)SHIFT_MASK + 1) return 0;
    return (word)WVAL(((uword)a & WORD_MASK) << ((uword)n & SHIFT_MASK));
}

static inline word __b_word_shr(word a, word n) {
    if ((uword)n == (uword)SHIFT_MASK + 1) return 0;
    return (word)WVAL(((uword)a & WORD_MASK) >> ((uword)n & SHIFT_MASK));
}

/* Divide magnitudes to avoid signed MIN/-1 overflow. Negative results use
 * truncation toward zero; kbman requires exact divisible results (4.3). */
static inline word __b_word_div(word a, word b) {
    a = WVAL(a); b = WVAL(b);
    uword left = a < 0 ? -(uword)a : (uword)a;
    uword right = b < 0 ? -(uword)b : (uword)b;
    uword quotient = left / right;
    return (word)WVAL((a < 0) != (b < 0) ? -quotient : quotient);
}

static inline word __b_word_mod(word a, word b) {
    a = WVAL(a); b = WVAL(b);
    uword left = a < 0 ? -(uword)a : (uword)a;
    uword right = b < 0 ? -(uword)b : (uword)b;
    uword remainder = left % right;
    return (word)WVAL(a < 0 ? -remainder : remainder);
}

#endif
