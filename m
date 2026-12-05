Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796494158;
	b=wbLbOWKpHNgpikN1ws9P0JB/YXsnh8CrSD09sasYclwEv1QGHfVMccrkbUz0UN7iVRz5
	 ExQeR1xM9eg6HcklIFtyqGyGTYlGcoMA6UmWGXZzN/3BHaTOiL4Cc7pwmHFQP5h3ze/dG
	 lB1t18FFeMce/TCqR2xLsdCC3FpcuNI5KLGlGylEqNGDl6KomW0LLilthmMJcVYNiS/ly
	 yl4wH1xI3IytGA42RTiQHhttbeLr0IBuivvCxWnWpkqucfmDhxyAvKKbVbn3iDk6OmpZm
	 9MpLnfDVmRYISE0RwFGU8cZcmZCtlABiAH+06sFGmF3DNw6Po1JffI+s4P+/r6O82vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aXAOc9lq4OSt+fuHfFT2hYCch8fOIzA0zNeG0KMeidY=;
	b=opyalC5jwsGOFDPT1iQzzZeM90xsxgI5o0XbjqSjydpJmOFXl209bFZgCA5kdeFFLAGW
	 vW8p+DEdO9ESERKBjX8il18cbvkGvFaXrS+PCVllMp1FFNYeBEmI5gjpsr9bw2yL1rwpd
	 lj41vh7pd9mKEePWyYltM6U5X0GI9Bk32z6SBEDa+DrA4LshGSUTf06pKt1LciEMEjHP7
	 63etGZEJRYmkSS3u5fLyi/2RnDrmXk0kscDLbrEVYhD0NInC0FhaSZf7F/zSN/lxv/M8b
	 Jv5LqHxgVZxcvQMY5LdjQRW+Tqtc9Yh6Jlq4+AkrL40a0mHmdRFq1xRJ2YX6dqrUM+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msy2hx5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1E5606A31F;
	Sat,  5 Dec 2026 18:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msy2hx5F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796494158;
	b=f1p8lfT+17rBHhV4DP5zBtieUbUbanFXw126ZLltJU//wQUJyokjlsFqcF5u2a1K1iKn
	 xmLFauEPuGGj9p8PjdDaKHpxZJ8Xf+CFC5bE/PEJd0ZBud4QP+0+wh268giSEghpq8XPY
	 6hZzHrZf+ilTGtmiHsvza5SuVcfz3868q3BU8kP2PDNNS+/xdqHHBfahkFWuUDmiziA2b
	 kcWMGK6CfZ+0DRntrS82ebUxXoK/IFM4xK3Cz7vA1Xcb6F4vEnStv4C3rie92J7bjUwtm
	 s9yTx/aOJLxfsNhGAhyov4Zu5mH20F7w1k/BQ639Fi6cvgyjc6XX3VUMbiJDYaZewng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796494158;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aXAOc9lq4OSt+fuHfFT2hYCch8fOIzA0zNeG0KMeidY=;
	b=fmmBRVNyYK65OP9oSu9D5AmLQgQOr9I3IDSZ3UHcWzKC1XDconLQgJfR8ltSWAAl2cp5
	 O23LcIlrUATmANaz8PDxegB1voTbK7kFQye8l2ZHJQstjE4EdjHL0bkNrFdSajuB5ax8z
	 FKiwu3bvZIcxSC0c9RrdHlFY9x5seNfOu2iNPdUyh0mS8QFzC/xAM6KxHliiNfX5huAnX
	 rRRjKV6h4k1WcDuE4AN0XeFcTaaTAftL7Xpfwn62yptbpI/+VTRYOWT3EltvRZx45StSt
	 k6l6zVpTQJSRbpVgsg9sPzzeizcDx/iJT2KUAK+Fp8XhMKgFBqcZCAw2RH4cOqQkNlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D8E21F00A07;
	Sat,  5 Dec 2026 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494158;
	bh=aXAOc9lq4OSt+fuHfFT2hYCch8fOIzA0zNeG0KMeidY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Msy2hx5FzIqj/HuIKxmWnfJ1tpOqRGOqwIrMcCiUYolCqBRi9BelOnTEsD2krVHwK
	 sWlb5u/TnhuOD7h+IJ2OgJZYAUbvVnRp8wxE7sERw9o4xo/kDVBJsCq1cGc7fHw4fe
	 OHx5L9HCls2n9UA7eQEJfYpSSdOhOcGj5YRZq6Vp8f6YYOF5oBwZLgesRq8Ef7Hj2A
	 W7Pl7do/ssABogHpg8ztE4mkJvisWJvr2Vqkr4S1dkaa12QiinZsYudXq+mcmZ906x
	 aExYaDreqnD2xSji18cIIIOfz08IE10WnCnogz0GD4hkQSCQQ5B25/zBqDOfHcc2zT
	 vgaAjppjLYOUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF17E50417;
	Sat,  5 Dec 2026 18:09:16 +0000 (UTC)
From: Binoy Ravindran via B4 Relay <devnull+binoy.vt.edu@kernel.org>
Date: Sat, 05 Dec 2026 13:08:50 -0500
Subject: [PATCH v5 3/4] livepatch: Select TASKS_RCU
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-klp-series-v3-v5-3-3d60c8ea9316@vt.edu>
References: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
In-Reply-To: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Joe Lawrence <joe.lawrence@redhat.com>, 
 Song Liu <song@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
 Jiri Kosina <jikos@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
 Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Yafang Shao <laoar.shao@gmail.com>, 
 Jaidev Shastri <jaidevshastri@vt.edu>, Binoy Ravindran <binoy@vt.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796494155; l=1416;
 i=binoy@vt.edu; s=20261123; h=from:subject:message-id;
 bh=DMnHXbuHIi3R7KUsokhb3bYOI/XWDhO3d/tPZFxIgYs=;
 b=Bi1bLxTY+XhHWaMmDe5YG8w+G95xFp7XTFfBIcVL+v01KVgG8hanCDDOL4vN2GFYkyfOuI5BB
 2oKiBcWZwRvBudcStK0X0r3Lp2uPtOJUUGtiZd0z6ju7L9G8t28FCwv
X-Developer-Key: i=binoy@vt.edu; a=ed25519;
 pk=4cNdKPHP0InmhK/9bb7Tm2ZMUXUvLGfw1pmVt5b98fA=
X-Endpoint-Received: by B4 Relay for binoy@vt.edu/20261123 with
 auth_id=1622
X-Original-From: Binoy Ravindran <binoy@vt.edu>
Reply-To: binoy@vt.edu
Content-Transfer-Encoding: 7bit

From: Binoy Ravindran <binoy@vt.edu>

The transition waits for exiting tasks through the SRCU read side of
exit_tasks_rcu_start() and exit_tasks_rcu_finish(), which exists only
with CONFIG_TASKS_RCU. Every kernel that can enable
LIVEPATCH already builds TASKS_RCU. TASKS_RCU defaults to
NEED_TASKS_RCU && PREEMPTION. LIVEPATCH depends on dynamic ftrace, so
FUNCTION_TRACER is set, and it selects NEED_TASKS_RCU. Every
architecture that selects HAVE_LIVEPATCH also selects
ARCH_HAS_PREEMPT_LAZY, which rules out PREEMPT_VOLUNTARY, and none
selects ARCH_NO_PREEMPT, which PREEMPT_NONE requires, so PREEMPTION is
always set.

Select TASKS_RCU explicitly, so that the dependency is documented and
holds even if those defaults change. This changes no configuration
today.

Suggested-by: Yafang Shao <laoar.shao@gmail.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Binoy Ravindran <binoy@vt.edu>
---
 kernel/livepatch/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/livepatch/Kconfig b/kernel/livepatch/Kconfig
index 4c0a9c18d0b25..683d6993e207c 100644
--- a/kernel/livepatch/Kconfig
+++ b/kernel/livepatch/Kconfig
@@ -12,6 +12,7 @@ config LIVEPATCH
 	depends on KALLSYMS_ALL
 	depends on HAVE_LIVEPATCH
 	depends on !TRIM_UNUSED_KSYMS
+	select TASKS_RCU
 	help
 	  Say Y here if you want to support kernel live patching.
 	  This option has no runtime impact until a kernel "patch"

-- 
2.39.5


