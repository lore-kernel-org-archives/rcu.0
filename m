Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764928;
	b=go5Y8k6K3K8TQvhE3vIy3OBAdgIsjCnqaVT0cDBEN8NIwkqHsYw4WGFt6rtLVhuevy0B
	 9xc7mB2nXek80Yh3oU1Qm/urnvjtUSYNKtj5vt+piSiSTV4x7o8a3N0bd9NNn4/nEuTDM
	 ZFDumYLMFOSvo4102XvBIO02lQHcsfP9sL99/4Ird1ULkZGKAQL6TXQqIIewfXva8Dlrx
	 JOTDZxErIln8ihbuvZW3uLmwEZYZCDkRmGGhgZTzNd/DX/7Ag2w4X1HyXIlo8JPn3NcJK
	 03Db1HSneYtPN2ZZpuQ33wEwPK3gbZISMmXmAOUSB3nwchcSNTpdHLzYxWx+0et93Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x5HgXVtWbjfc0907m1S1dlV7nAeahY5upIZXxzXipMk=;
	b=vJ+IV3etqjfiTlGifiJZFMzl+VD7dpaaxeeXHaUmJk+DXIu6fXeUfdvrXRW3oT4aeLQq
	 rj/40PjnOb7lwra/01+8AkzaVyJQZCm9nDVihuCjvI/dFNlbmz9QyJeh7sC6lPHk3bBs5
	 cSH8LNnswmdXyFoMc0g+2NUGWoM32mTqrW/yRNRBlwt11o27tDBcyRyIU5jShryiBT9TY
	 dUEVUuA5kyCE2I0xZbP8LNgiFoqJWunHdFPaSKgCqqzY4yS9vIJBOSGYeDlFxnFBIAgAk
	 RZ0N0ezL5TobPiFFtjs0tXArNYf7p3hYqK2+VgeGdKqskn1yRnUq4tZQ2JkQAbgIMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bg1/wE2p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BED606A32F;
	Tue,  8 Dec 2026 21:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg1/wE2p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3CAF1F00A06;
	Tue,  8 Dec 2026 21:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764928;
	bh=x5HgXVtWbjfc0907m1S1dlV7nAeahY5upIZXxzXipMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bg1/wE2pENBciS+L+U9bEehjtG48tidnMaQMTRm9lvO6oTJtVUvfMj34+RCBdcb5f
	 MEoCDreMBjuRk0xHd88W5yZB18emk+Z10po7SWNLg7EB2sA3Nc9A9a6o28EBcukTRo
	 0Qsg/37yVHiqELq8K3QahHnKG0AFLd1jvIvNJ4g8jEGe3pbL8NeuLWrtLOtXR2Zofd
	 1vLq3x9AsTzGkC7c48gShqkKme/IG1+f3QYj/cc5Y5i+dYeXU3GZuOEld+mqjqe04R
	 L5fDG1UZlN6JdjZn9ZRlFqcK5rCvE79JXC3Ap3MrUO/Ux5eh/GrqJHxQJA/leTQuSD
	 quYsSc96tIm0g==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	rcu@vger.kernel.org
Subject: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
Date: Tue,  8 Dec 2026 13:20:08 -0800
Message-ID: <20261208212023.2149318-17-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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

ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
taken the recursion lock. The Tree RCU version is a notrace function,
but the Tiny RCU version is a plain inline function. An out-of-line copy
of it is untraced only because inline implies notrace.

Make it __always_inline, which implies notrace. No functional change.

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: rcu@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/rcutiny.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
index e56ded733b1b..3f01ae1cdafd 100644
--- a/include/linux/rcutiny.h
+++ b/include/linux/rcutiny.h
@@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
 void rcu_scheduler_starting(void);
 static inline void rcu_end_inkernel_boot(void) { }
 static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
-static inline bool rcu_is_watching(void) { return true; }
+static __always_inline bool rcu_is_watching(void) { return true; }
 static inline void rcu_momentary_eqs(void) { }
 
 /* Avoid RCU read-side critical sections leaking across. */
-- 
2.53.1-Meta

