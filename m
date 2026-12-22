Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934594;
	b=Nl40+iaI0u05tDfQgdoE2fUiJsq29XZvFuZaQVsKnGVWfGdozNMYqxH3z6Lmwz2EXZk4
	 yFz6bpQ4GFqYKgNPFpZW319PQ4jnuZq3doZoxxMfjjsaXgvA3I0Ek/tD4T2qo8QmcsZvT
	 REzLq7huN9mQoYWzlYGSjLt1EgytkzuCQWwrh1eawkX5uZpNu+3UMyD77cqGo0X6hf5ja
	 tca48k0eRYGFM3sQrupMFkV22bm5rBZ1RY9VgDxQz+hG/wHz14vwmEOdGHAzEzj+eHd8k
	 9CHp5FG0vQBhiusxHE6kBu57yJ0/wUeJull13H5/0NPwuJU7cHMYGgaI5jcmb/vSDbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BuLUAfMwuaW0mj456M5vWpgVcNGfc3gd+SrRoJwcUF4=;
	b=i1awzNKThYx9F2Rz0fMj0T2XFYr9TdB67JbQX7HJg2thQ093xFB0GUQ5sq5jHjqxg5Mu
	 NoBIW+EZNFmsDTRzfJpPrNWoaGKcQcIw7/1dTQAQE7r9Ur7Pk3PNwrGmW8m1y+j25p9w0
	 jqcSZS34ZsTlRATBUTVKq9MLnHbL+F90sXqxtICro1fBpD72e3Ez7/seYJ/ndyl64Zei9
	 u612kVeaYHCcpqV6tmECze7Yj4PydMcduNa9Wo6IJ+z909DfmH9nPzD0lZGkiKe0Za1So
	 0snJKQ0dP+E8UX4mf3P0jV/byH3f1/YsqzPb0A/MPlbuw7+yVratDsOM0r3HXcrrpuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br98q9Ri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D0A606A336;
	Tue, 22 Dec 2026 10:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br98q9Ri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E031F000D9;
	Tue, 22 Dec 2026 10:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934594;
	bh=BuLUAfMwuaW0mj456M5vWpgVcNGfc3gd+SrRoJwcUF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=br98q9RigumpMNiwDLy5x+hT1Vgmyt19DqFzlHT7ne2gAWHIEwV+5wd7ssxIA9KCd
	 jXphZ1MRJfr+liy35KXFqrzWwpQTJtUMrlMrd3/zs6Qrhbj0xs1yTFk31L3dAovu6W
	 joscT/tuvTm6OdWxGvhG/B5RESEy2njwKWf2d4mVTPjh2/17C51pQJfDXzjl18kEd6
	 3N055Qew/bJ0X0cJd8qRFjZ7rDhUfuQ/jm838VLlmD7laJ9FFTldlhiJL2kxSVk9cf
	 uxF1/IAwlWSUVL5BIxHEevIkAwi9pa4AXDQ8Blp99qXr8OLBaTb6yeJs4UtiBWCXPV
	 cL6TWhmfULkRA==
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
Subject: [PATCH v4 3/9] rust: DmaFence: Add ID accessor for FenceContext
Date: Tue, 22 Dec 2026 11:15:29 +0100
Message-ID: <20261222101534.620641-5-phasta@kernel.org>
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

A FenceContext has a fence context number, which can serve as an ID
field. This number can be useful for owners of multiple contexts to
identify them, store them in an XArray etc.

Add an accessor for fctx.nr.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 5300448882e7..755b089c8610 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -135,6 +135,14 @@ pub fn new<E>(
         })
     }
 
+    /// Obtain the FenceContext's ID number.
+    ///
+    /// This number is unique for the entire system.
+    #[inline]
+    pub fn id(&self) -> u64 {
+        self.nr
+    }
+
     fn next_seqno(&self) -> u64 {
         self.seqno.fetch_add(1, Relaxed)
     }
-- 
2.56.0

