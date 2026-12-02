Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211614;
	b=026su5r/Mmt5oe5azWtmdks+RUuPPjlni76bPq0NjqmJahfZxtSmBA0Va5uWN/U1O33f
	 Ig+D4JInA9rkQaI5d+G+P0SkDVpBy/snMYdKCv8xegUHc3Ck+C4a4Mb3gjuPQDRxKFzhS
	 13Ja+RaOzwsik/43UXmNONAa7GysDY6CPAII8LhcpH7DPr1nVAzlzSX6L7htYSoN56dVt
	 MjHGRczMx7IRGm2H3YQqzDPUHyPBmECGvNuTi0buemtRA+5afOGhre5Oh2Aer10UrxVQA
	 eIefvo4oFa+6a21vjQDW9jG8CGDUdcxNTheAXzOKtr2fxxe3j1fx4/7gnJPx9N+Sq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CTC0NGl+gn6K/Ev7/WRzoi5Z9SyGzqqJK0cSV/zyFzo=;
	b=tGj93r6LefaKt3qAr/vS7tdeixqR6nvsS2BmYRzthSpxKvrvrtuFmPGJ7Epb/hMK+hib
	 vKPBMRStGX4u3wmWjZ/xj1Dh8t0Z/IBuRfRNIApnfx5eDHEJ2AAoaDj2UJmgkGCjl83Tg
	 XafB354wFfg9AAYj6Zi+cn0DqmlvOT3+VHTsN/iZTlHHBhzhC1d0uqjkAaRyDshcjWIVX
	 qu77fWJZiCR9BNrCDu/RxTvD7/gPHze24JSxhD4u/j7r1xoBX31SMUx/21+5Ei3ufVKIr
	 okvCY0pa5jPuzBqoZ/YKcpcHqI0td7Q1tte3cILA/TCD7xl/3mN7je2qucLHTWKnS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9+pPlZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA5E606A325;
	Wed,  2 Dec 2026 11:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9+pPlZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47FA91F00893;
	Wed,  2 Dec 2026 11:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211614;
	bh=CTC0NGl+gn6K/Ev7/WRzoi5Z9SyGzqqJK0cSV/zyFzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g9+pPlZm8o6IjND7/t4s6EUQQy+bs+a4QClP3i/2GkEf+pMX5hmVAE/ZIjaqbvU2E
	 5cvclyddcq8LpQGn+IpraOjrqpgXkLbGDvnwPTjopli3D+nGWjLBH63pAe4A6Zt+Wa
	 du1104Nu80pJK7RHGjz0pju02gp2gj2s1gvjk89JNhnxClYA4R7yGt5BscXqCDEHXz
	 N68/q+OxzXzAbURc1oB5kWVOqsBf9fYgkEQkmxI+v8BTDEhHp6/KRI4NygDYA15Qi5
	 FnDrImxKgY+crzYneLOGKJdYNkPpp5OUv5S6o/h1K9Ma2qfExpCtgiEdfZodCq+uYu
	 w42qLmUvH3gHg==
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
Subject: [PATCH v3 2/9] rust: DmaFence: Implement Deref for FenceContext
Date: Wed,  2 Dec 2026 12:39:08 +0100
Message-ID: <20261202113914.1660411-4-phasta@kernel.org>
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

A FenceContext carries data, which the user should be able to access.

Implement Deref for FenceContext.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index a1d851656562..5300448882e7 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -86,6 +86,15 @@ pub struct FenceContext<T: FenceContextOps + Send + Sync> {
     data: T,
 }
 
+impl<T: Send + Sync + FenceContextOps> Deref for FenceContext<T> {
+    type Target = T;
+
+    #[inline]
+    fn deref(&self) -> &Self::Target {
+        &self.data
+    }
+}
+
 impl<'a, T: Send + Sync + FenceContextOps> FenceContext<T> {
     // This can later be extended as a vtable in case other parties need support
     // for the more "exotic" callbacks.
-- 
2.56.0

