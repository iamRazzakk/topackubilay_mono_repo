/** Spinner for app boot (HydrateFallback) only. Pages use skeletons. */
export default function Loader() {
  return (
    <div role="status" aria-label="Loading" className="grid min-h-screen place-items-center">
      <span aria-hidden className="size-8 animate-spin rounded-full border-3 border-primary border-r-transparent" />
    </div>
  )
}
