Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211623;
	b=s4rhS6GzJEd3Wnoc2yrAciAkNpBaUOEQL8GmkN1cYpe6e2W9KcsR3M6YeivtCzXSHlPu
	 1t1BRDqMHoag7d3KWRTzMritd/Oqc4cLJGGvbNIK9wX/OX/D0DnVT0M88gmAZX1IlJBlp
	 G1D6oE7yV98Yvczgl/5OdJPfx0GirZCB4O02T47R4jPXTO8wBDpqS9XcHA0V9f/VYlol5
	 yjjrgaubv/6McUaZhklQZCOG2TtWsV+yTvG1KANTp+dWc9UmlLkuMzZkBnb8ZcpPrZehg
	 z+WXPtrWOISmbObdPqhmcw2YZsfUKOsojW4GtatR+2zIWIrqldd5ZORsHyYh1RPZwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kFO2o9d1HuvRpw65wW5KNZGSLKA1liz6URUAihp77/E=;
	b=VZ3MnVWAvioacUCmCBUtToAE6FRHc06g/0lUYGLRL3OP02bUPOedQ6fB0ax1xXzJVE8s
	 P6mkxVFniwinhBLGqoI78hhepK+bhtTyeW0CtR/Yo1KLU5OcR6v0Q3xwhM5g1JXTa5IbQ
	 7dEWxhabBpQOIHp93cfu2qmowk//yK3pNb4cJoalgVlK5kLqZDvBvXh3AmG4jeUvXUT8F
	 0AhdWPeaUX018XWwDz/3MCOPRej9WcVm1T1hFoQINnqEXe1QVPQEa037MhmrUUCTC44+b
	 2hwc5d1TiK2tjDR9FfsueD2t/Ah2Ae3eKs5fs5G7G4rs3qvffLootki7MCuneTOy/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OE/z7IUA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07922606A323;
	Wed,  2 Dec 2026 11:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OE/z7IUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319731F0089B;
	Wed,  2 Dec 2026 11:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211622;
	bh=kFO2o9d1HuvRpw65wW5KNZGSLKA1liz6URUAihp77/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OE/z7IUA3dnKlpTjNB8LN4qPlqbS+KZ/tE/KMNXntzZayfZsc5uTr6TyNgLFc0bLY
	 QUxNwUmgblTyNPWUIYFB81gBJo/IsoDHi4AS9MYhLppexYqMiBsiwEYqYDkSJOXc6Q
	 p1i5i9AgWypEcShPDRYxCJB+DXzOnXaibp3WCN/4Z1P99qB4RN8ustTI8+BV196DwN
	 CsZWKxUtVuUq4lrmsEopKhQP0D3ylo4DELYKoANYVuOQGY5Bia1ZIY8bXpJaV7+tKu
	 xGpsPux20X3ytSEnvzc88aNtZhwEnxvRftrYKTBGdbggeeJ298gv2OWkl0gm2UoXXz
	 s5Pqu/qXf8fQQ==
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
Subject: [PATCH v3 3/9] rust: DmaFence: Add ID accessor for FenceContext
Date: Wed,  2 Dec 2026 12:39:09 +0100
Message-ID: <20261202113914.1660411-5-phasta@kernel.org>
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

A FenceContext has a fence context number, which can serve as an ID
field. This number can be useful for owners of multiple contexts to
identify them, store them in an XArray etc.

Add an accessor for fctx.nr.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 rust/kernel/dma_buf/dma_fence.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 5300448882e7..897308f60dd3 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -135,6 +135,12 @@ pub fn new<E>(
         })
     }
 
+    /// Obtain the FenceContext's ID number.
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

