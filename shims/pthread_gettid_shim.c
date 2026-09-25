/*
 * libvcodecdrv.so imports __pthread_gettid, which bionic dropped in Android 9.
 * Without it the 32-bit Mali driver fails to load and the 32-bit zygote
 * aborts. Forward to pthread_gettid_np.
 */
#include <pthread.h>
#include <sys/types.h>

pid_t __pthread_gettid(pthread_t t);

pid_t __pthread_gettid(pthread_t t)
{
    return pthread_gettid_np(t);
}
