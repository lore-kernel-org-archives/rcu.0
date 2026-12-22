Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934626;
	b=cdhTlTknT42l1V4FIThZlUna3TpWmGpeJar+T3z6S+ccNzbGrkZtLUowRnoyWbjTQ2Je
	 1Bf4LCDmFTriF5/AYkDAz1f2mPsZMdggiiG+bYxahryE8LrC4kZ7hNgO3QDRpMIJ9yW5D
	 x5ZzYGBeUXL2MmrbpS5WMCplmUyWbA1KYCxEYT+MjZWgNtfDcGp6ynN9H0dxE+v0dXPdF
	 P50CnJNSZt1YGqh5WqPaS/KhT70obl8T+n0VRMyZevUtQTaWk2njY8n9W86AB4GocD7CQ
	 NYvLJD0Kn0/3IBkbUlvlOBy2XJw69tl/v+qRivMTIVr7OIhAP56EB4VIXOiIaA8ecWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lxj9QExBGCYgIamdrjeMTMmm7vO8xpLW2ipytbsT63o=;
	b=Zmbqra4lhgcTHobV7nMPDwxD6XNetAZTwY/LA/uDkno2gSDFCUh92687+xVbzbd7VIGb
	 n/HGqMfOD6iYZzn2C/rUjRTtiBYoSmc7ke+jSq3mNkZElYfG23sEWh4rq28ccXac+5VQi
	 /OBPW1pNWtdqgFqxJHYfQs+A+LRdrum1aXIut3eDqunwRm1nK3gokce0Jpokzsv05q54A
	 nivQN3rTabT724jZySqtBluQt0M11kwECiN83Gfz4UYUEeZtB9n8ypvjheDrbUN6GBoua
	 Y2P3Q/Cbqe/7YkDMJqDMzbwsxEEfIfK+RTLeNWb5MexIIuEcy0j95zQhjqlVpCa9Mhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDxh2CTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CF5606A333;
	Tue, 22 Dec 2026 10:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDxh2CTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B9C1F000DA;
	Tue, 22 Dec 2026 10:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934626;
	bh=Lxj9QExBGCYgIamdrjeMTMmm7vO8xpLW2ipytbsT63o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PDxh2CTnw4V6kWEmWEZcKSsXb6odQz5xekAn1o6kc2au2pjNkMZ5ligGx6gtvPERJ
	 ythvI9BmwE0hjvRVPU/yTaeEi/SEPl8Z8/UGbr3OY+X3QH56APEkk+o9DJSbfjhUsl
	 Mo+TeBQ2qH7yquz4CkXRX/2A7u+rjsn3vsU0fbcG80CS67N6zXG/0MYUwkL+cIq5RY
	 S1eTfUxmFClvEeapRAlY4jHQCYSpPT7NT2Wcg7p11Auh0E5B9NFvFSp6JoXQMp4uuv
	 q6uw3ENvCONoh9UEV9tsigsR7hnXo5aiTUp420Kbo7Kq8YgNjgMUN5pndr3kflz16D
	 xvtIJJlcl99cA==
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
Subject: [PATCH v4 7/9] rust: DmaFence: Pass result in callbacks
Date: Tue, 22 Dec 2026 11:15:33 +0100
Message-ID: <20261222101534.620641-9-phasta@kernel.org>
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

A FenceCallbackRegistration invokes the on_signal() trait functions
specified by the user. These callbacks always get executed, even if the
fence was signaled with an error. The user must then be able to react
accordingly.

Memory ordering is ensured by the C backend.

Change the on_signal() trait function so that the implementor always
receives the fence's actual state.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index c18699f6e2c1..12641f2b1a56 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -298,9 +298,12 @@ fn from(e: AllocError) -> Self {
 /// }
 ///
 /// impl FenceCallback for MyCallback {
-///     fn on_signal(&mut self) {
-///         pr_info!("Fence signaled!\n");
-///         // Handle fence completion
+///     fn on_signal(&mut self, status: Result) {
+///         if status.is_ok() {
+///             pr_info!("Fence signaled!\n");
+///         } else {
+///             pr_err!("Fence signaled with an error!\n");
+///         }
 ///     }
 /// }
 /// ```
@@ -315,7 +318,7 @@ pub trait FenceCallback: Send {
     /// An implementation likely wants to inform itself (e.g., through a work item)
     /// within this callback that the associated [`FenceCallbackRegistration`]
     /// can now be dropped.
-    fn on_signal(&mut self);
+    fn on_signal(&mut self, status: Result);
 }
 
 /// A callback registration on a fence.
@@ -402,11 +405,17 @@ pub unsafe fn new<'a>(
         // embedded into a `FenceCallbackRegistration`.
         let reg: *mut Self = unsafe { container_of!(ptr, Self, callback_foreign) };
 
+        // SAFETY: `reg` is a valid `Self` pointer. This here is literally an
+        // executing fence callback, hence the fence is signaled. Its signaled
+        // bit has been set with a strongly ordered atomic instruction on the
+        // same CPU.
+        let fence_result = unsafe { (*reg).fence.__status() };
+
         // SAFETY: `reg` is a valid `Self` pointer.
         //
         // The backend ensures synchronisation so whoever holds the registration object cannot drop
         // it while this code is running. See `FenceCallbackRegistration::drop`.
-        unsafe { (*reg).callback.on_signal() };
+        unsafe { (*reg).callback.on_signal(fence_result) };
     }
 
     /// Returns a reference to the fence this callback is registered on.
@@ -674,8 +683,12 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 /// struct CallbackData { }
 ///
 /// impl FenceCallback for CallbackData {
-///     fn on_signal(&mut self) {
-///         pr_info!("DmaFence callback executed.\n");
+///     fn on_signal(&mut self, status: Result) {
+///         if status.is_ok() {
+///             pr_info!("DmaFence callback executed.\n");
+///         } else {
+///             pr_err!("DmaFence callback executed, but fence has an error.\n");
+///         }
 ///     }
 /// }
 ///
-- 
2.56.0

