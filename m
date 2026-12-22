Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934586;
	b=SBBot9cR1ywGT4vPM5qvwTCB5pMR+clbnyDLH4klpMh1XrnaVLbqNQ4uj4PsElFC+Vq1
	 OtONwwONS84jKfzD08vjZB2/M1Q5ErpvFHeq9c+PDTGXlVJcnS8gCV0GpiHnDVaoJaztC
	 HZujX3e01/5SqErPX4xumEZ3Vr2bZq6Ynux4Tzdi3FzgfGkrJvCUerOlAajTcFMCOkXgJ
	 +TpHSUyzhLhXfV7Xtx1i07uFOAWEhKb0zaEeuqFkiA8W3EpDLBGsxgdW1VM4EW5366trc
	 x75UFAZsHz3v9gq+2TggoTzMYHwg6k0AiAnyB7sNWiCJpuXW0Bny6ZeF0RWNjMMUmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CTC0NGl+gn6K/Ev7/WRzoi5Z9SyGzqqJK0cSV/zyFzo=;
	b=emh4XDWep8wP162OWYg/sismpd5wHBgWa5Ub7PJ6lEuyq6L5ejvQ479VsN+CbVQcqpLJ
	 WjAH2wz6XtVjyTEMdQ/gt5atfv3cgGcjRrGUvrtTv/8P50px4FO/hXBExoBR3AxCEel2Y
	 JgaMO9oPCLWdUzCPlLduSF0gdsbpeMSsczVGvjYzZD9FRoGK25WVDmE4pMkOoto1Pf9sh
	 rLW6cOLLT6uOk13ouzwX5kaznb6V/+Fo+10nRlwBkoorFf/EL5EWPLHfgqrlHv2anzWV8
	 q/gMQ+CkOPPRUP2kEKXDEFlh+JMkcA6u3zQCs3uIT9ZLZLvDW4cux8ILZ0FCO3RjI3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCtA8n9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D2F606A336;
	Tue, 22 Dec 2026 10:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCtA8n9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243841F000DA;
	Tue, 22 Dec 2026 10:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934586;
	bh=CTC0NGl+gn6K/Ev7/WRzoi5Z9SyGzqqJK0cSV/zyFzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YCtA8n9PipAR4H3q18YVG6i6tQ2tFWI8tzo3rvi7/Eb4y7gqNgrv5wm+cypYLSrV5
	 4WrIXTJChGC0cbntD+m6Wb2mLgHtRyVXdTnyzr3ZrMgts4KcIk0qPP6syAgt2UtcG7
	 GuR5cOjwhBZjZZ1cWcBvMtvfFPxopbL6hh5OuPcj3mKVQXZ2acmJleWqdQaJlv4fXh
	 Y4ZcPW/gcuqBmq+QimtCafMO3snfU4K1HKGGsDN1C9IslbWQ5fENYA0QUpgVNSbC2W
	 xW4ElNpjX9EU1K5wkEr2pCAlES78ugmZdyhdHV4dP2QFGMzHyQFsgDuZSvrYMIKsg/
	 mCyCOzUeZPTNA==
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
Subject: [PATCH v4 2/9] rust: DmaFence: Implement Deref for FenceContext
Date: Tue, 22 Dec 2026 11:15:28 +0100
Message-ID: <20261222101534.620641-4-phasta@kernel.org>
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

