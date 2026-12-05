Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796494159;
	b=dO4CPl1w0fTXEZlceD2RsuTMiN89OjVkCcKkhQO8uTmjQIu3J1DbXAIpdW4KtLzqV8K7
	 H4/BMdZJQ1jFouOPn3E9QZkhUAzqvGsrIVHZTGMWBWTSwgHAXRP5Tpi6Gc0mygVkvNY9u
	 DqOZPgFL6cN3oVTLILp73eZsdoPIRnkLXVNcnOx81/q0IpY27sGdArDJ1NTnPgZg6s+hM
	 DgcMlfHAu6oxBiMsZyFHHFzwah2r024h69maBjgtGEQjtbZCI2pZRT94oEDGG86CM5TOx
	 NkF19M0BMHFtFTWWGKatYS5XyHpvlUExHEeZ0/NtudQm4Q9XppdaK4rDp9uImQ/5V4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYtKBhMOSWNyqhp2Da15jqozdDIfewXIgmlcNkQbbks=;
	b=aUwU9Ayz7W2/JrJr3Bc6z2rCYCHE2FDNKgMhh3BmADkAuxenptp3tXldGlCJcDOVgEHa
	 wf0sCetpBfg79hVVTJzAZcIzmhuc6QXQVG/l6ofvFDUV2nFXwpkNsoPTbVRMGQLeDQc+Y
	 M45IAXEeWDh1n0xJEcd/N0OuasWYDyuhVV7RDf3wkWG4WYzbPMClJdZcrZWy7SWg9G30j
	 ixlEsCRWb6DAnJtNG0NAh5pfJhJzJLYpHWsWj/PD8wKPJERwZ/CSqssJC4zmxclx+bOOu
	 zCTvbx66ukZ1fztzYNu6CE+G8iSYeffWtGSwKne5uFerrTQlsWcBRuMmrQZYBvk+sjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slgcpu9U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68435606A68E;
	Sat,  5 Dec 2026 18:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slgcpu9U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796494159;
	b=rQvyLjKiVmve/NkmYeD9SHg5e5IKF52fKBw5SShQvI3rRB+DrkMj2gVadlEROp6MF9Q7
	 sIW64/RAfwRfj04JVycbZkTUmJaurB/zeU1aUc0K+Xw+KQ4lom9hyPuBACsxQlt8wmaZ0
	 EluSZZCLsszX00TaA4dWetjEx2DJ34imGBeqg8sWOVsovtIDu9E3H/UmvvF88EA8lRKO1
	 en0LZTkR9vNb3CRaoIKSFBuyvfDjepUwWPTf/qTJB05WagdR0L/owSbHyVqppqbA5LwcF
	 HMcr5xZCP7t0MINzAhXH1eGN+TTn3hOwKDCfkQa6cjQj66rhkNWkqB1QhA62qjOHong==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796494159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYtKBhMOSWNyqhp2Da15jqozdDIfewXIgmlcNkQbbks=;
	b=XkdmJLC1AHufSCJbv/ic7yMpspU1ANeq8Szg9n5lo/82eUDbUyzKJ5xeanoSoM3L5oZP
	 on1jtC31N2fXaF7oD1v0yNGIUGul8q/svMrjhR121+/ujd9skcKlkhN4jZ/RJtWTbd7/d
	 ZUdMnFEn1Rm/cZLNJB1CYDbUoizXndPc67YmkVuLL10FCBqf30xj5PgrX223xn/Oq8NZG
	 rQmQzrV0dYxj+il76xRRjpuB8c0KYXBNaetZ7gUhdUeHgSWsuytvR+L+8RSfsnxppUUSo
	 K4YPuiXO0mFj9Iv8ZZggTJ9oYh9VOHvY4QNwsUQ27nLr0Jmp8JgyC/xRxHkVhoGxvJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1112D1F00A11;
	Sat,  5 Dec 2026 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494159;
	bh=uYtKBhMOSWNyqhp2Da15jqozdDIfewXIgmlcNkQbbks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Slgcpu9U2lk/m4sC6ISApvuI+NdtbnSI1kTHd9ZlyfTgMrah1GUZDv6Y8w7RQqa3t
	 K4/Og6eH9vD6KhYdo7ytYs/1rf6vOwyPgCNdTU/8RQR7ufwtXgyk5hxg6ud8QmZhQA
	 ghwDRLUx9C7wvJOanYiZWkwkKs3tOAdF/3ssaXFj0GfPFBOlTcY1arMWdKpUlpoD4m
	 Lq3aZjeCILfzkHUfrQ29ix/eiVK8lUwlk1jRRm9aH5+b6vyXtYrXNZqHg4WJz6g+bD
	 vcGufWPftnbBIwsIQFM09dGO7Grxmjn85xXjfiqi4dra/SJwzwZw743akFBIIFGw/K
	 1quEs0QyGqqZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91F5650413;
	Sat,  5 Dec 2026 18:09:16 +0000 (UTC)
From: Binoy Ravindran via B4 Relay <devnull+binoy.vt.edu@kernel.org>
Date: Sat, 05 Dec 2026 13:08:49 -0500
Subject: [PATCH v5 2/4] livepatch: Retry klp_synchronize_transition() if it
 fails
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
Message-Id: <20261205-klp-series-v3-v5-2-3d60c8ea9316@vt.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796494155; l=1490;
 i=binoy@vt.edu; s=20261123; h=from:subject:message-id;
 bh=NHnhoqu3pvbfAPAmNIb4/cO6IvGrSFIiTbm1/DrqJDk=;
 b=gciIaYqsJ1RDG9MiJ5/H7UXk03xrWJ8tsKDdgsafVuYer4LIjo/gpBbK7q6gPku/JJfhEP0/x
 t7Wfny6RxpODGhbHbLTEj1HaZVins9xZ6csSZIXwiSi7jgCfaVPVAy0
X-Developer-Key: i=binoy@vt.edu; a=ed25519;
 pk=4cNdKPHP0InmhK/9bb7Tm2ZMUXUvLGfw1pmVt5b98fA=
X-Endpoint-Received: by B4 Relay for binoy@vt.edu/20261123 with
 auth_id=1622
X-Original-From: Binoy Ravindran <binoy@vt.edu>
Reply-To: binoy@vt.edu
Content-Transfer-Encoding: 7bit

From: Binoy Ravindran <binoy@vt.edu>

schedule_on_each_cpu() returns -ENOMEM when it cannot allocate its work
items, before it queues any of them. klp_synchronize_transition() ignores
the error, so it can return without waiting. The transition relies on the
wait in several places, including the two that the following patches add
before func->transition is set and before the transition completes.

Retry until the wait succeeds. The callers can sleep, since
schedule_on_each_cpu() itself sleeps.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Binoy Ravindran <binoy@vt.edu>
---
 kernel/livepatch/transition.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9e..33095e888e10c 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -10,6 +10,7 @@
 #include <linux/cpu.h>
 #include <linux/stacktrace.h>
 #include <linux/static_call.h>
+#include <linux/delay.h>
 #include "core.h"
 #include "patch.h"
 #include "transition.h"
@@ -71,7 +72,13 @@ static void klp_sync(struct work_struct *work)
  */
 static void klp_synchronize_transition(void)
 {
-	schedule_on_each_cpu(klp_sync);
+	/*
+	 * schedule_on_each_cpu() fails only when it cannot allocate its work
+	 * items, before it queues any of them.  The callers rely on the wait,
+	 * so retry until it succeeds.
+	 */
+	while (schedule_on_each_cpu(klp_sync))
+		msleep(20);
 }
 
 /*

-- 
2.39.5


