Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211674;
	b=kSWk/3hiuxfwE1t9tFQYFNHfkS3nCHT1/Cyj00p1vwAbOmu9ysWzJt3IL/hiJgZLnLcX
	 eQ5g4mKukq1m5ee9PTKMyFFyrWK2qU2shBiX20X4W7ExsIYbTmZ/LxqmUHDX7go5KtbZR
	 eSQ0F/Oytlls66CvC2fs0gyBtRkcGJGirlUALoSJFdrOrQAQOL8A6w8+rIH6cCvAopNil
	 AX4QdyrzHGGgmgti8hC1dT6YhDwKhHm9UfoPO/StxcxhL6LRX7DL7LFqwhbVVnHcJOoUT
	 VUZiW5923/w22QvzB7skD8UybbmMfxWEm3HBd1FgvcKl2ZUwK2Kw/KvSpY34O07eZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VNp12YEnvd0ryL09OTM4yDACw+B7mRG2efhueX/BrKI=;
	b=ITqWygKhMov6drYhAy+55zIi25sqn0Yd22Wjwtu5E03l2g/OhfNGimms+Ntaejxt4hmZ
	 6vuz1SESB80UesYLlPI/Dm7+WTPe012CYkpJhQnoD/CIDKyQuRcO80WLlRs3E+4sIhj2c
	 f99cPV5aMzrHPu27x6OK4Fsjod8TBP6JiVWGbIZhHvfjkltunLnicfgAzWaWRKmAMz4Ur
	 lyAPw/wJmAnN5eRxisb1rVbeG7UcIcG5zCVPq62PLUaqfhV/3/BPCjnzCsfeQ6ypTvVf0
	 1LaWtwtwNXcv19dtzvyykD0cQvNabeXhOiJ1TuVgsYYHmSdcWVQdqMMoPTihYGOx4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLLc+0Ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B55D606A323;
	Wed,  2 Dec 2026 11:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLLc+0Ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594D61F0089C;
	Wed,  2 Dec 2026 11:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211674;
	bh=VNp12YEnvd0ryL09OTM4yDACw+B7mRG2efhueX/BrKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dLLc+0UitJ7wM3/uSF9kVvnwtMpcsBgu/jjO6PZ+dmmIT284KAV2ca9hjP21wt5DK
	 eTgoII32Q6k45FGhrw7P2K8Z56YV64YdLCASAvcR21InNif4AGGAdjkFrNxjUibV/u
	 DHjfJIS0JqHdL+y3hnulAMxmsqK4kKBii62ehJeZM4+HSc5CaVYygpskMZJU3lJ3lY
	 QOgB0mN6xWSzCCXKPE6v5QDpmRnHrcYBMMxuTRSXQrC/mDX2Ahj/7SfiNtQH+5LTCG
	 BTjNLLXufRaFUyk2U9Sg9HWykL15xfT3muM7ajDrGVCjJ/mm70ZJ5pr+X2k5kWIWEg
	 Uh+pHLp1jPivw==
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
Subject: [PATCH v3 9/9] MAINTAINERS: Add drm::JobQueue to drm_sched's entry
Date: Wed,  2 Dec 2026 12:39:15 +0100
Message-ID: <20261202113914.1660411-11-phasta@kernel.org>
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

