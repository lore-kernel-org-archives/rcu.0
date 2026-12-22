Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934642;
	b=SYa9dJjgpu+Hex9OBTWw5IIRquVM2DZHHeLQaSn39xcVDx05oq2ACkgxZWd4Ne5iEFEW
	 pvMS5pC3Y1pshA4Ud2kIYOec3BqlUS4cIQKIa8PM4drP1ZIM6wHY2tqaM20+yq4wMTXel
	 yaqQCQFkY+IITq4IA8VeeZgVeYlFuAm2IojTvYGO3zUoBaiCjP5nR1Mq9pqkyzNpLZ/fS
	 JQjSY7i6BvOYObhQivoEGa3cbD9gmnabOV2hccyMQoGPpMGOIlRFDQmOK2aM3lDQxeeuH
	 PbKoX77kTAXxy455/KkJgwDsZaapUOWiF1l8U1eEPkhCTvGR/iZXHglCYrkMCNF/ifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VNp12YEnvd0ryL09OTM4yDACw+B7mRG2efhueX/BrKI=;
	b=XdKnkeDOBhNMvKT4p0mkFBd7btwjNymFj0n/C3gbqISgSxW9J8OwKVxV2znlHhmIeVoo
	 MTNW8aQP1nSupHUz7Yw2pD5ocMVeKHnLlcaCHIWKRjF1NiWPC+6z/aYhT6P+YZiPAaaXb
	 e+cIdy1AKBLELS0ZIevkHjybpmx2lmmGVJc93z3yofSgBO+N9A1U4Wujk7/9AO9E5HmOE
	 2yskLF1IWpt6RMn4YiZiwv/XCepRE55UyinTPLi1Zhesl/OB8C4YszymClt9fRzJPdFsS
	 bpXYG30oJMZyw+nBBdJiFPt0gRYDtVg9T3KKcjmfH7J2HPUtAukLPKGekhweuxGBtXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2jmWlKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977EC606A31A;
	Tue, 22 Dec 2026 10:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2jmWlKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7F51F000DB;
	Tue, 22 Dec 2026 10:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934642;
	bh=VNp12YEnvd0ryL09OTM4yDACw+B7mRG2efhueX/BrKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2jmWlKG6Oe4kr1KTbI8iAhDdSFKp113Tfc4cGYPzrAPEY8qHAfWicqByiWe1GtWn
	 jUBzMg649YlgiaOCQkdJ3PbIvGIHDX9fl2KYfs1UdPzrekTbubjlU3GjElVyjFUvUB
	 +wCDb6kivWBqzKkK3NZWTzizxuo3JtQD4KN97DxLd/r+warTtxzqVSbMun4JTDncWj
	 GR4jmoI6Y6HxVFnIOekNOswxHEFtYvzB/aRsn2YUPSOs0DTUZVPh7KCB4NTpdwg9JU
	 lrOv4nmCu/5fLTowxtYaQsNAXl3PMg+nRJjMqWtXgwveFkvydsgPYTGdNp8i6WNiFe
	 48xsKRpZUKDwA==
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
Subject: [PATCH v4 9/9] MAINTAINERS: Add drm::JobQueue to drm_sched's entry
Date: Tue, 22 Dec 2026 11:15:35 +0100
Message-ID: <20261222101534.620641-11-phasta@kernel.org>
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

The DRM subsystem now provides drm::JobQueue, a Rust dependency manager
and load balancer for GPUs with firmware scheduling. Since it resides in
the same problem space as drm_sched, it is reasonable to maintain it
through a common entry.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d35cdeb5f730..e4ff2dde1780 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9267,6 +9267,7 @@ T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	drivers/gpu/drm/scheduler/
 F:	include/drm/gpu_scheduler.h
 F:	include/drm/spsc_queue.h
+F:	rust/kernel/drm/job_queue.rs
 
 DRM GPUVM
 M:	Danilo Krummrich <dakr@kernel.org>
-- 
2.56.0

