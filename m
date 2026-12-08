Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764907;
	b=tO/e1gxO2mW7NganYWs2/M/GNwUBF3MrvuzUmIXNIBwlQ3omzjAEuybONB5Rt+LBD+gH
	 QTptVLSy/it0JVRefPJsE/LDEqAqI/E245h16d0FFqWF6bNlWhtGde50fdlK88B1fWYPF
	 X187g7RPt1LXuPkMTeKvFfYyp+I+wlfa03r/tBsX7gPjxV9hMxf+CecM6yA3vtyWSdd4N
	 L7dPUPhEAD4GE30REmoNQPTxg6Fq3mqVF+DneUAGYnJsnsHWL0QNsRvPJnpfm5Lxwcd2A
	 ttgl8iUjV0pe00Xid7nV0g/NSYarAANN5akKCwoUNycBrGZ5yLM5Y7T66geWFeDr6kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yZFQWjO+OXNLBx8pA9Vzxu7lp4QWCA58glBoZ1liHP4=;
	b=j2ZQp+8etPQswIQQg0hdZSjr8FCaMeguTl+1eZevxrNpiVxic0mkG2jrY95/Q9V/Ae+t
	 uOTAfqM7HnCBkkbHnYx8OnVbqzGaEgcOC2kZn+8350iF2OBPErcfpe5Dr1Ww2T3UUrFgK
	 esd8yzlJ3oB/LFjupKLBBnX0S8SW8SFZFJuVdkf5PSE0CjhZ8/QQWPuHE4ofu6BqCmJy5
	 tkc5JBWw71Gye4EILMc1ke+53tR4g+CCV/PHLaeTRQLyPl9/70HhXXoL6Wanw0stloCtE
	 DQS3Fb55Wh2jr7PWNYa2X8MnZbsDbFtTw41yw/C2wJrMeQfnP/5qXBc2kkwgzF6iv7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+J4KlTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15118606A333;
	Tue,  8 Dec 2026 21:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+J4KlTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C521F00A06;
	Tue,  8 Dec 2026 21:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764906;
	bh=yZFQWjO+OXNLBx8pA9Vzxu7lp4QWCA58glBoZ1liHP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g+J4KlTdlUzMRzjs0gKYyO2SJryTzMo4Edv4goFeSeLvQlAoF4dk8jf73FzCkd03O
	 KrrnAQ3RysNUEWN2vaJaqrX/67T351htAY/btmY6nP47gh4u6RqjbY/GoUVupcVUs/
	 SjXpxlEWLy3Q9DpcI4wxwYd9IFDFtYqMzGG/pDr/tdF1qpcAfM6VSxFuuO2dJP0cUE
	 yeFnOasddIw6QffHtWDqKELeOYjNSQ7PL0d17pPlDLKVAvAsH0SphSQIUraZG5f096
	 Ti4Q2gcLOVIMTXAFQ26fg9jvyokcirL/NSS3ZvLy9B/3bUbqNQDMTMQ7vi0bzyBty5
	 rSGrpmmo1DC0w==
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
Subject: [PATCH v4 12/31] srcu: Make the fast notrace read-side helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:04 -0800
Message-ID: <20261208212023.2149318-13-song@kernel.org>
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

srcu_read_lock_fast_notrace() and srcu_read_unlock_fast_notrace() are
used by tracepoints, and their comments say they cannot be traced. They
are plain inline functions, as are srcu_check_read_flavor() and the
Tiny SRCU versions of __srcu_read_lock_fast() and
__srcu_read_unlock_fast() that they call, and the Tiny SRCU
__srcu_read_lock(), __srcu_ctr_to_ptr() and __srcu_ptr_to_ctr() that
those call. An out-of-line copy of any of them is untraced only because
inline implies notrace.

Make them __always_inline, which implies notrace.
srcu_read_lock_notrace() and the Tree SRCU __srcu_read_lock_fast() and
__srcu_read_unlock_fast() are already notrace. No functional change.

Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: rcu@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/srcu.h     |  8 +++++---
 include/linux/srcutiny.h | 12 +++++++-----
 include/linux/srcutree.h |  2 +-
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/include/linux/srcu.h b/include/linux/srcu.h
index a56fbe7bbcaf..929e76540f80 100644
--- a/include/linux/srcu.h
+++ b/include/linux/srcu.h
@@ -487,7 +487,8 @@ static inline struct srcu_ctr __percpu *srcu_read_lock_fast_updown(struct srcu_s
  * Used by tracing, cannot be traced and cannot call lockdep.
  * See srcu_read_lock_fast() for more information.
  */
-static inline struct srcu_ctr __percpu *srcu_read_lock_fast_notrace(struct srcu_struct *ssp)
+static __always_inline struct srcu_ctr __percpu *
+srcu_read_lock_fast_notrace(struct srcu_struct *ssp)
 	__acquires_shared(ssp)
 {
 	struct srcu_ctr __percpu *retval;
@@ -651,8 +652,9 @@ srcu_read_unlock_fast_updown(struct srcu_struct *ssp, struct srcu_ctr __percpu *
  * Used by tracing, cannot be traced and cannot call lockdep.
  * See srcu_read_unlock_fast() for more information.
  */
-static inline void srcu_read_unlock_fast_notrace(struct srcu_struct *ssp,
-						 struct srcu_ctr __percpu *scp) __releases_shared(ssp)
+static __always_inline void
+srcu_read_unlock_fast_notrace(struct srcu_struct *ssp,
+			      struct srcu_ctr __percpu *scp) __releases_shared(ssp)
 {
 	srcu_check_read_flavor(ssp, SRCU_READ_FLAVOR_FAST);
 	__srcu_read_unlock_fast(ssp, scp);
diff --git a/include/linux/srcutiny.h b/include/linux/srcutiny.h
index 47a368f945e3..0645767b5f55 100644
--- a/include/linux/srcutiny.h
+++ b/include/linux/srcutiny.h
@@ -89,7 +89,7 @@ void synchronize_srcu(struct srcu_struct *ssp);
  * __srcu_read_unlock() must be in the same handler instance.  Returns an
  * index that must be passed to the matching srcu_read_unlock().
  */
-static inline int __srcu_read_lock(struct srcu_struct *ssp)
+static __always_inline int __srcu_read_lock(struct srcu_struct *ssp)
 	__acquires_shared(ssp)
 {
 	int idx;
@@ -104,23 +104,25 @@ static inline int __srcu_read_lock(struct srcu_struct *ssp)
 
 struct srcu_ctr;
 
-static inline bool __srcu_ptr_to_ctr(struct srcu_struct *ssp, struct srcu_ctr __percpu *scpp)
+static __always_inline bool __srcu_ptr_to_ctr(struct srcu_struct *ssp,
+					      struct srcu_ctr __percpu *scpp)
 {
 	return (int)(intptr_t)(struct srcu_ctr __force __kernel *)scpp;
 }
 
-static inline struct srcu_ctr __percpu *__srcu_ctr_to_ptr(struct srcu_struct *ssp, int idx)
+static __always_inline struct srcu_ctr __percpu *__srcu_ctr_to_ptr(struct srcu_struct *ssp, int idx)
 {
 	return (struct srcu_ctr __percpu *)(intptr_t)idx;
 }
 
-static inline struct srcu_ctr __percpu *__srcu_read_lock_fast(struct srcu_struct *ssp)
+static __always_inline struct srcu_ctr __percpu *__srcu_read_lock_fast(struct srcu_struct *ssp)
 	__acquires_shared(ssp)
 {
 	return __srcu_ctr_to_ptr(ssp, __srcu_read_lock(ssp));
 }
 
-static inline void __srcu_read_unlock_fast(struct srcu_struct *ssp, struct srcu_ctr __percpu *scp)
+static __always_inline void
+__srcu_read_unlock_fast(struct srcu_struct *ssp, struct srcu_ctr __percpu *scp)
 	__releases_shared(ssp)
 {
 	__srcu_read_unlock(ssp, __srcu_ptr_to_ctr(ssp, scp));
diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
index 93b76e543894..f3a485d23892 100644
--- a/include/linux/srcutree.h
+++ b/include/linux/srcutree.h
@@ -381,7 +381,7 @@ __srcu_read_unlock_fast_updown(struct srcu_struct *ssp, struct srcu_ctr __percpu
 void __srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor);
 
 // Record SRCU-reader usage type only for CONFIG_PROVE_RCU=y kernels.
-static inline void srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor)
+static __always_inline void srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor)
 {
 	if (IS_ENABLED(CONFIG_PROVE_RCU))
 		__srcu_check_read_flavor(ssp, read_flavor);
-- 
2.53.1-Meta

