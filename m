Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211640;
	b=ME3gaVxaY5Eso7kckuXvps7fHOVtut96pwteNEFZJ1sIwvt8KZXzhF262sqQIMx1qeMq
	 azQ7vINSvsw796a4io6HuguODn2aJ1aZIKD5WN/Q8Fxr819sZjNx2YLyy01oo2hGFHAaQ
	 Hmsf6fgCl0Ufvf+At+C96LGgNZM6EyKpnP5PtWkFoiBu20+ANWQMwTBzLj9Kw0rIc+rws
	 j8a40oIBgfbMdi/4v/u0XiiyO7rMaMFYzTaYaI2xSVw0E7UuBr/dw0iVj8qsnn9z6Tich
	 Ffvrgb3bipS3JRfF1Sq2OeFffu0ou9Q+VF1cgYFgWf2PJNneNF/ZsgtXNHOVjZlBmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=206EW84dhTKJR9FoYAr/ZDVTdFIkPpF8gpxSQFbPF/I=;
	b=ujJ3X3M6A6mOoOipmv3nnUV2NN6a7J7ZTvhdltVr2/rUoMiT3YEHUDugGx+guOCayOz1
	 7L1ao22BGQOTC50IN7k70HiA1gEZFfd0Ka/m4U/wuy7kay59LzztZjWnhhhTIbh+AKEiK
	 b3YMqZlaqokJ04WEamX4D5bcshqTnTHR1UbCHF4B1uzgHmw6jmqtcFtD4l0GLL76lW45S
	 oWwOrzDhBhbGgQq2noNCKVG6jxl9WQFyEJHQp+mKOeA6HtGOOHLosQNs7+ezJlrmYxRW2
	 JR5Qpo1idnlOmGti2BqvMW2TUxVQy9wp2XKS0T97MEwJPV+0aZeqgSMpQCQS1dmzy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd0qKYcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22984606A31A;
	Wed,  2 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd0qKYcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35BE1F00893;
	Wed,  2 Dec 2026 11:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211639;
	bh=206EW84dhTKJR9FoYAr/ZDVTdFIkPpF8gpxSQFbPF/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fd0qKYcvI3bdP1AUnVskG1+H3csdbJ0GLQlVgVaYVvGZLr1NcaF9Lv3ElKYswJz3b
	 b44krKtsE6gBQ87y5aKUegoX9OLegaC39IcEPjprq2t0qdl9ggSFD6jfg4FC5zzFBf
	 zZ5VO3GP+zk+LlYJJMZWg24hVP5aXe21seWYheQpOcavUTV4Trm8CD8fKr7/NUuKxX
	 uhl4v4mVnHfiqS0rN8JXC4VPM9+0oTw2wmRnCG9jFi810a3k4lWx1WaAU91l6rwov/
	 d5l+ucEqrYoX4CYl4LqimI/J8TbnctDA1B+uvrQ8Mf2lkV23Li6DT2IsZt3KvvTcUO
	 8zukSM8LaFdjA==
From: Philipp Stanner <phasta@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Lyude Paul <lyude@redhat.com>,
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Yuvan Shen <yuvi.shen@outlook.com>
Cc: rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: [PATCH v3 5/9] rust: DmaFence: Replace call_rcu() with RcuState
Date: Wed,  2 Dec 2026 12:39:11 +0100
Message-ID: <20261202113914.1660411-7-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202113914.1660411-2-phasta@kernel.org>
References: <20261202113914.1660411-2-phasta@kernel.org>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The C dma_fence contract demands that a fence's data disappears no
earlier than 1 RCU grace period after the DriverFence was signaled. So
far, we achieved this with dropping the DriverFence's data in a deferred
manner with a manual, raw binding call to call_rcu().

However, this call_rcu() does not solve one problem: It is conceivable
that some driver data must not drop in atomic context; but call_rcu()'s
payload *can* be executed in atomic context.

Moreover, the current developments in drm::JobQueue, where a DriverFence
is always coupled 1:1 with a Job, allows for dropping job and fence
through a work item.

We can satisfy the grace period requirement in a safe yet performant
manner through RcuState, which only waits for a grace period if the
specified grace period has not yet passed.

We can exactly identify the right grace period by creating the RcuState
in DriverFence::signal().

Replace DriverFence::drop()'s call_rcu() with cond_synchronize_rcu().

An implication of this is that fences must for now drop in process
context until someone finds a more elegant solution. Document this
requirement.

Adjust FenceContext's drop accordingly, replacing the rcu_barrier() with
a synchronize_rcu().

Suggested-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 132 +++++++++++++------------------
 1 file changed, 54 insertions(+), 78 deletions(-)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index c04b68fe67fe..41233e9c3934 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -21,6 +21,7 @@
 };
 
 use core::{
+    cell::UnsafeCell,
     marker::PhantomData,
     mem::ManuallyDrop,
     ops::Deref,
@@ -42,7 +43,10 @@
             Atomic,
             Relaxed, //
         },
-        rcu::rcu_barrier, //
+        rcu::{
+            synchronize_rcu,
+            RcuState, //
+        }, //
     }, //
 };
 
@@ -58,6 +62,8 @@ pub trait FenceContextOps {
 /// A dma-fence context. A fence context takes care of associating related fences
 /// with each other, providing each with raising sequence numbers and a common
 /// identifier.
+///
+/// A FenceContext must drop in non-atomic context.
 #[pin_data(PinnedDrop)]
 pub struct FenceContext<T: FenceContextOps + Send + Sync> {
     /// The fence context number.
@@ -65,7 +71,7 @@ pub struct FenceContext<T: FenceContextOps + Send + Sync> {
     /// The sequence number for the next fence created.
     seqno: Atomic<u64>,
     // The name parameters can be accessed by the dma_fence backend_ops. UAF
-    // errors are prevented by the `call_rcu()` in `drop_driver_fence_data()`.
+    // errors are prevented by `synchronize_rcu()`.
     /// The name of the driver this FenceContext's fences belong to.
     driver_name: CString,
     /// The name of the timeline this FenceContext's fences belong to.
@@ -149,20 +155,17 @@ fn next_seqno(&self) -> u64 {
     ///
     /// This is needed because many times, creation of a [`DriverFence`] must not
     /// fail, and allocating might deadlock in some situations.
-    ///
-    /// The `data` you pass here must not perform any operations that are illegal
-    /// in atomic context in its [`Drop`] implementation.
     pub fn new_fence_allocation(
         &self,
         data: T::FenceDataType,
     ) -> Result<DriverFenceAllocation<'_, T>> {
         let fence_data = DriverFenceData {
-            rcu_head: Default::default(),
             // `inner` remains uninitialized until a `DriverFence` takes over.
             inner: Fence {
                 inner: Opaque::uninit(),
             },
             fctx: self,
+            synchronize_rcu_cookie: UnsafeCell::new(None),
             data,
         };
 
@@ -243,15 +246,10 @@ fn drop(self: Pin<&mut Self>) {
             panic!("Forgotten fences in FenceContext.");
         }
 
-        // Ensure that the driver cannot unload while there are still dma_fence
-        // callbacks running. At the same time, the RCU barrier addresses the
-        // problem inherited by the C backend, in which backend ops callbacks
-        // might be accessing the fence while it is being signaled (or shortly
-        // after). This could cause UAF access on the fence context's
-        // `fctx.driver_name` and `fctx.timeline_name`.
-        //
-        // Wait for the RCU callbacks in `DriverFence::drop`.
-        rcu_barrier();
+        // If a DriverFence signals without doing a synchronize_rcu(), and a
+        // fctx drops immediately afterwards, then backend_ops still accessing
+        // the fctx might run into UAF if we don't wait for them here.
+        synchronize_rcu();
     }
 }
 
@@ -615,12 +613,14 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
     // necessary so that the C backend can free the allocation (coming from our
     // Rust code) with kfree_rcu().
     inner: Fence,
-    /// Callback head for dropping this in a deferred manner through RCU.
-    rcu_head: bindings::callback_head,
     /// Reference to access the FenceContext.
     fctx: &'a FenceContext<T>,
-    /// The API user's data. It is essential that the data only performs
-    /// operations legal in atomic context in its [`Drop`] implementation.
+    /// A cookie that helps with reducing the number of costly calls to
+    /// `synchronize_rcu()` in [`DriverFence::drop()`].
+    ///
+    /// Gets set when a [`DriverFence`] signals, `None` otherwise.
+    synchronize_rcu_cookie: UnsafeCell<Option<RcuState>>,
+    /// The API user's data.
     #[pin]
     data: T::FenceDataType,
 }
@@ -659,6 +659,8 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// In the unlikely case of such violations, a panic is thrown.
 ///
+/// A DriverFence must drop in non-atomic context.
+///
 /// # Examples
 ///
 /// ```
@@ -831,7 +833,6 @@ pub fn signal(&self, res: Result) {
                 // must not have been signaled yet, which we check directly above.
                 unsafe { bindings::dma_fence_set_error(fence.as_raw(), err.to_errno()) };
             }
-
             // SAFETY: `self.data` is valid because `self` is valid.
             let fctx = unsafe { self.data.as_ref().fctx };
             let _ = fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
@@ -839,6 +840,11 @@ pub fn signal(&self, res: Result) {
             // SAFETY: `fence` is valid because `self` is valid. The lock must
             // be held, which we acquired above.
             unsafe { bindings::dma_fence_signal_locked(fence.as_raw()) };
+
+            // SAFETY: `self.data` is valid because `self` is valid.
+            // The lock guarantees exclusivity.
+            let rcu_cookie = unsafe { &mut *self.data.as_ref().synchronize_rcu_cookie.get() };
+            *rcu_cookie = Some(RcuState::new());
         }
     }
 }
@@ -955,15 +961,15 @@ fn drop(&mut self) {
         // dma_fence_is_signaled_locked() because the C backend wants to get rid
         // of the latter.
 
-        // SAFETY: `guard` is valid until the `call_rcu()` below.
+        // SAFETY: `guard` is valid.
         let signaled: bool = unsafe { bindings::dma_fence_test_signaled_flag(guard.as_raw()) };
         if !signaled {
             pr_err!("DriverFence drops unsignaled. Danger of memory corruption!\n");
-            // SAFETY: `guard` is valid until the `call_rcu()` below. The fence
-            // must not have been signaled yet, which we check directly above.
+            // SAFETY: `guard` is valid. The fence must not have been signaled
+            // yet, which we check directly above.
             unsafe { bindings::dma_fence_set_error(guard.as_raw(), ECANCELED.to_errno()) };
-            // SAFETY: `guard` is valid until the `call_rcu()` below. The lock
-            // must be held, which we acquired above.
+            // SAFETY: `guard` is valid. The lock must be held, which we
+            // acquired above.
             unsafe { bindings::dma_fence_signal_locked(guard.as_raw()) };
 
             // SAFETY: `self.data` is valid because `self` is valid.
@@ -988,59 +994,29 @@ fn drop(&mut self) {
             return;
         }
 
-        // SAFETY: Valid because `self` is valid.
-        let rcu_head_ptr = unsafe { &raw mut (*self.data.as_ptr()).rcu_head };
+        // SAFETY: `self` is valid.
+        let data = unsafe { self.data.as_ref() };
+        // SAFETY: Access is exclusive because we are dropping.
+        let rcu_cookie = unsafe { &mut *data.synchronize_rcu_cookie.get() };
 
-        // SAFETY: `call_rcu()` is always safe to be called. `rcu_head_ptr` was
-        // created validly above. The module must perform a `synchronize_rcu()`
-        // or `rcu_barrier()` call to guard against module unload.
-        unsafe { bindings::call_rcu(rcu_head_ptr, Some(drop_driver_fence_data::<T>)) };
+        // Make sure none of the fence backend_ops can access fence-data anymore.
+        //
+        // TODO:
+        // This would not be necessary if the C dma_fence backend were using a
+        // spinlock to properly synchronize its signaled state. Fix it in C and
+        // then remove synchronize_rcu().
+        if let Some(cookie) = rcu_cookie {
+            cookie.cond_synchronize();
+        } else {
+            synchronize_rcu();
+        }
+
+        // SAFETY: Valid because `self` is valid. RCU above ensures that all
+        // accessors are gone.
+        unsafe { drop_in_place(&raw mut self.data) };
+
+        // SAFETY: Valid because `self` is valid. This is the initial reference
+        // from when this `DriverFence` was created.
+        unsafe { bindings::dma_fence_put(self.as_raw()) };
     }
 }
-
-// TODO:
-// The entire call_rcu() mechanism in the drop above and the code below would be
-// unnecessary if C's dma_fence_signal() could be reworked in a way that after it
-// ran, the caller knows that no fence_ops callbacks can be running anymore.
-// In other words, if the dma_fence backend would use its spinlock for full
-// synchronization.
-//
-// Then we could move the drop_in_place() and dma_fence_put() upwards into the
-// drop() implementation and call it a day.
-
-/// Finally really drop this `DriverFence<T>`
-///
-/// # Safety
-///
-/// `head` references the `rcu_head` field of an `DriverFenceData<T>`. All
-/// accessors to that `DriverFenceData<T>` must be gone by now. This must be
-/// ensured by signalling the associated `DriverFence<T>` and then waiting
-/// for a grace period until calling this function here.
-unsafe extern "C" fn drop_driver_fence_data<T: Send + Sync + FenceContextOps>(
-    head: *mut bindings::callback_head,
-) {
-    // SAFETY: Caller provides a pointer to the `rcu_head` field of a `DriverFenceData<C>`.
-    let fence_data = unsafe { container_of!(head, DriverFenceData<'_, T>, rcu_head) };
-
-    // SAFETY: `fence_data` was created validly above. All the fence's data will
-    // only drop below, but the raw pointer to the raw C `dma_fence` remains
-    // valid because the reference count is only decremented at the end of the
-    // function.
-    let fence = unsafe { (*fence_data).inner.inner.get() };
-
-    // SAFETY: `fence_data` was created validly above. The user has already
-    // dropped the only conventional accessor to the user data, the `DriverFence`,
-    // one grace period ago. All accessors are gone now.
-    unsafe { drop_in_place(&raw mut (*fence_data).data) };
-
-    // The inner `Fence` explicitly does not get dropped because there may be
-    // many more users / consumers, each holding their own reference.
-
-    // SAFETY: Once a `DriverFence` is initialized, the inner `fence` is valid
-    // and initialized. It is valid until the refcount drops to 0, which can
-    // earliest happen once we drop the `DriverFence`'s reference here.
-    unsafe { bindings::dma_fence_put(fence) };
-
-    // The actual memory the data associated with a `DriverFence` lives in
-    // gets freed by the C dma_fence backend once the fence's refcount reaches 0.
-}
-- 
2.56.0

