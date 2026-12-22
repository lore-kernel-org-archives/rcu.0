Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934618;
	b=PDasHg8Dx7c5pVwhHq/LsBDS+Ek1Pmy3BHbq3zLz0P8G3trmexbLKUQY8hjWKwTZOsd2
	 mpFmI1fFUozLuxFSzO9+ohfIVmiOszyYOpBMNU0W/Gwgi8Y/2S8iaSm/3nLN2tKMbznLb
	 b3XNnrTXOBmkRnWAzizjOWh+Zk7ZWsMaXEx+2nhCUDgAX1FwCdDQNTffHjV1d4qro004s
	 GcSgvLiASmGpEYRw2vm3fo/Ru+SQ5fAYkTtvH94gOmgMNN7e5MlFTLBsrPi8HunCypjIC
	 WsNbGRXmCLTwJJXT0zRUZ5kx/KUw5BSx2aDTbLnXzCk2HA24iXtceUPVRPXZxekSf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b6BVu8U+VB4SIXGHp2Krnp0GsyivVqRcZTJiEIOMzVs=;
	b=tN2tjaymIgkHhIoqz8m7YQnggpEniuzApm8IHyQCS4qRZZphKIsf/BbkqckalFblqrNb
	 IZ98UvtGqL32/82ClXU5uVEAwt+zgDnmEB+H9zpSB+9bOCJDciERgVe6MWou3esBapNwO
	 xrwNZ7oV8Z0jj2+1As+upi1oU7srYks9JL6vGZpvRFCVgU+/a8fwPMVQqsKRlE9FJBuaT
	 CxHNvtD8dQN/AmLY2cUpWFNQu2PiOorMMsI5aRzbrBanS+N6clJ/6VkpwAy58bVMu3I9N
	 72JyFrRO4064Zh3yfSF9/svy2rmuH4EU+L+CkgzqkZmyIFFKsxVzdgH3hGv4+FkUH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLHhyknV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79482606A333;
	Tue, 22 Dec 2026 10:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLHhyknV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64A31F000D9;
	Tue, 22 Dec 2026 10:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934618;
	bh=b6BVu8U+VB4SIXGHp2Krnp0GsyivVqRcZTJiEIOMzVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KLHhyknVs81+AqC/lWCDorCd9LaXT2X9a/pfyutumqyfjFBgWhSyznbGzOfasBciv
	 9fXIukJVkBtSCMFStV1nWP4kswhHm0oXfWIwDT/4/itm9nYk+waUEz3Vj56GOr0UMb
	 7YgZOHQKR1iLiX12Mx4FNpTalZ9GD6R2bkvtlO4R4PxsaNl98sh/5nFCBoJH5oQsIR
	 a3Te5Xei7igTRwarW48lqaKsZrXyEbpMlK1PH0rft6O2+XhfB0PV5vgQMeVCyjQcFB
	 ZGDua1NjnX881e0gVSUBdAHP23MMAvWMuvX0BVI/KmEae8AcdFxEoCQ6UV5t0jtfOQ
	 eq19e6xSNRtfg==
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
	Boris Brezillon <boris.brezillon@collabora.com>
Cc: rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: [PATCH v4 6/9] rust: DmaFence: Replace is_signaled() with status()
Date: Tue, 22 Dec 2026 11:15:32 +0100
Message-ID: <20261222101534.620641-8-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222101534.620641-2-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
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

As it turns out, our dma_fence abstractions lack an essential feature; a
problem which is partially inherited from the C backend:

Despite it being a common pattern in the kernel, you actually should not
just check whether a fence was signaled and call it a day - it is
important that you also check whether a fence was signaled *with an
error*.

To make things more complicated, an error can get modified at any point
in time before a fence gets signaled. Thus, it must be ensured that the
signaled state is always evaluated before the error code.

Since the fence status is essential information that should not be
ignored, replace Fence::is_signaled() with Fence::status().

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 66 ++++++++++++++++----------------
 1 file changed, 34 insertions(+), 32 deletions(-)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 9028254f1e07..c18699f6e2c1 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -26,7 +26,8 @@
     mem::ManuallyDrop,
     ops::Deref,
     ptr,
-    ptr::NonNull, //
+    ptr::NonNull,
+    task::Poll, //
 };
 
 use kernel::{
@@ -509,39 +510,33 @@ unsafe impl Send for Fence {}
 unsafe impl Sync for Fence {}
 
 impl Fence {
-    /// Check whether the fence was signaled at the moment of the function call.
+    /// Query a fence's error code and turn it into a [`Result`].
     ///
-    /// Note that this can return `true` for a [`Fence`] whose [`DriverFence`]
-    /// has not yet been dropped. The reason is that the fence ops callbacks can
-    /// cause the fence to get signaled by the C backend.
+    /// # Safety
+    ///
+    /// The caller must only call this on fences that are already signaled. It
+    /// must be ensured that this is ordered properly against checking of the
+    /// signaled status (fence->signaled bit).
     #[inline]
-    pub fn is_signaled(&self) -> bool {
-        // We should not use `dma_fence_is_signaled_locked()` here, because
-        // according to the C backend's recommendations, that function is
-        // problematic and we should avoid calling that function with a lock
-        // held.
+    unsafe fn __status(&self) -> Result {
+        // SAFETY: Safe by the function's safety requirements.
+        let res = unsafe { (*self.as_raw()).error };
 
-        // SAFETY: Inner `fence` is valid because `self` is valid.
-        let ret = unsafe { bindings::dma_fence_is_signaled(self.as_raw()) };
+        to_result(res)
+    }
 
-        // To be as robust as possible for the future we guarantee that an API
-        // caller can 100% rely on the signaling being completed (i.e., all
-        // fence callbacks ran), so we have to take the lock.
-        //
-        // The reason is that the C dma_fence backend currently does not
-        // carefully synchronize the `dma_fence_is_signaled()` function with the
-        // proper spinlock. This can lead to the function returning `true` while
-        // fence callbacks are still being executed. This can be mitigated by
-        // guarding the entire function with the spinlock.
-        //
-        // The fundamental reason is that the C backend currently does guard
-        // setting of the fence's signaled-bit with the fence's spinlock, but
-        // reading is done locklessly.
-        //
-        // See commit c8a5d5ea3ba6a.
-        let _ = self.lock();
+    /// Query a fence's status at the moment of the function call.
+    #[inline]
+    pub fn status(&self) -> Poll<Result> {
+        // SAFETY: `self` is valid.
+        if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
+            // SAFETY: The fence is signaled. The C backend ensures ordering.
+            let status = unsafe { self.__status() };
 
-        ret
+            return Poll::Ready(status);
+        }
+
+        Poll::Pending
     }
 
     /// Lock the fence. A helper only to be used internally in this module.
@@ -669,7 +664,7 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///         FenceContext,
 ///         FenceContextOps,
 ///         FenceCallback,
-///         FenceCallbackRegistration,
+///         FenceCallbackRegistration, //
 ///     },
 ///     str::CString,
 ///     sync::aref::ARef, //
@@ -721,9 +716,16 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 /// let cb_reg = KBox::pin_init(cb_reg, GFP_KERNEL)?;
 ///
 /// // TODO signalling guards
-/// assert_eq!(waiting_fence.is_signaled(), false);
+///
+/// let status = waiting_fence.status();
+/// if status.is_ready() {
+///      return Err(ENOMSG);
+/// }
 /// fence.signal(Ok(()));
-/// assert_eq!(waiting_fence.is_signaled(), true);
+/// let status = waiting_fence.status();
+/// if status.is_pending() {
+///     return Err(ENOENT);
+/// }
 ///
 /// Ok::<(), Error>(())
 /// ```
-- 
2.56.0

