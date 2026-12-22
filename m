Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934602;
	b=aXOugLcccFcgIRAMgoekX89YfHAyvRkSnTzE9Yfj2FR8ndhKR8c9qemASIL/nMVEgTHS
	 97rh/sFYKPubgrTvjQ3k7BKrJmkFhsoG6lkPgtWuT3UFjx5x5Ehdf01Ex8ccMA3ZGtzJM
	 XiEkoz2cN5dqfrXeYfXGRjAikfaO6UxmRik8i3m2bBAu4dUUrikTgQ8/+94KcrPp3/xPy
	 OVQ/iA9kUXhVq+I3Qnm01kUghHC4HdMSK419OuiNwctYwWNTaAd2GeHlzMqqJ5+wICrXC
	 vEdSU6qqBZeEUYQLAoXQew9GpwPVD3fMpN/t9wPWGsDRRVVs84INZp1VUMQ1xMFCVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B3iDqVwWaPUjSiXABzJXaK9PSwDYhK/TwDihKoOm8z0=;
	b=SPnVxOhKtdXMmU7Wofd012O4RClUqVffo9jettjq6jyI7HIB3IC52cy4azgAZjEx4F3V
	 ATSykuDiwSi0s8n7QQr6OsW/E3w3TNi0/KD1+8fo6mEV8uq0cPz56UWcysrS1VhpdHbkh
	 D9SXKwSkb8NCAQvl65IfkLkx5Re7gDtkOK0JYWLDGAwezDg+41Nh79OvhXEcun31YtZ5r
	 3dQ+j398Cy48nEe/dhPbYR8nYnXGympf/pb+Tzgj0cF4iAVuTyukxLSJ0qxVhcTRFh7oH
	 H5M+h8fxipNZIIeWoi2o88qqVBaiJ0GBFUl1GNmKoESrpGJIByAgmgklXWeuxd363jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoJGqtPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4B1606A31A;
	Tue, 22 Dec 2026 10:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoJGqtPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFF371F000DE;
	Tue, 22 Dec 2026 10:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934602;
	bh=B3iDqVwWaPUjSiXABzJXaK9PSwDYhK/TwDihKoOm8z0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WoJGqtPwxT8H/6NnOL7za/UIR970HgOPMndxdVOzDtQKJtnye5wjjY0qLqQV6FwKz
	 f5pPPjl62D1nAYZs3kwx4Ya/97WxaNNXawnaZEii4xaNRrfnqqkkHr7gbnHlaVv29x
	 fnmvSqzmXChX6m/8YhuD0gIWqw3nw3bRm2fLfG0Pwp+IsQmYhuFloUWdUD7iejDbPi
	 Gi7s4FTBSa+wvtsmMrLE1E9cwdvdPqJhEtxTMhVJJyN7/yCy4cRPr0PmK96GF5YSRp
	 TWIIsnydzkXXJ2TBCnjX1OfY2Ifn7aj+JrzrVG3qswIKWdPJam7pK7bZt1WWCq6wdM
	 oR94a6FyFTBbg==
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
Subject: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
Date: Tue, 22 Dec 2026 11:15:30 +0100
Message-ID: <20261222101534.620641-6-phasta@kernel.org>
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

The original design for DmaFence intended to comply as strictly as
possible with the "dma_fence contract", which, according to some, says
that a fence must only be signaled once. Thus, the implementation was
made so that a DriverFence drops on signal.

While extending JobQueue's capabilities, it was discovered that this
characteristic causes - unnecessary - trouble: fence-data must be
dropped in an RCU-deferred manner because the C backend demands that.
However, fences are often signaled in atomic context (e.g., interrupt
handler) where you don't want to drop, but signal as quickly as
possible.

Actually, there is no real hard reason to enforce that a fence can only
get signaled once, because the C backend is robust against multiple
signal attempts.

What is decisive is that a) all fences signal and b) they only drop no
earlier than 1 RCU grace period after signaling.

Don't drop a DriverFence on signal().

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 755b089c8610..d70cfcea94bb 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -822,7 +822,7 @@ pub fn as_fence(&self) -> &Fence {
     }
 
     /// Signal the fence. This will invoke all registered callbacks.
-    pub fn signal(self, res: Result) {
+    pub fn signal(&self, res: Result) {
         let fence = self.as_fence().lock();
 
         // SAFETY: `fence` is valid because `self` is valid. The lock must be
@@ -833,14 +833,15 @@ pub fn signal(self, res: Result) {
                 // must not have been signaled yet, which we check directly above.
                 unsafe { bindings::dma_fence_set_error(fence.as_raw(), err.to_errno()) };
             }
+
+            // SAFETY: `self.data` is valid because `self` is valid.
+            let fctx = unsafe { self.data.as_ref().fctx };
+            let _ = fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
+
             // SAFETY: `fence` is valid because `self` is valid. The lock must
             // be held, which we acquired above.
             unsafe { bindings::dma_fence_signal_locked(fence.as_raw()) };
         }
-
-        // SAFETY: `self.data` is valid because `self` is valid.
-        let fctx = unsafe { self.data.as_ref().fctx };
-        let _ = fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
     }
 }
 
-- 
2.56.0

