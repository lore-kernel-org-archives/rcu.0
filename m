Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192173;
	b=X3iZb3OtXRJ/wRs32c4/MJguYlY1y5CHkkdc1bkUiKWLRMdHbU5A1gRnt2pgEtXhTxzk
	 fo/rDn/wdigJ/RGHLjwj1A61JWhtdIfB+kIoX6PYdm+NlMD4rqufsVukVgGaBE1nsPfoa
	 mymOfbz7dUnXfmi6NkB3J1zSQdd+gEQmWUYFWGfZFCV+6qGuZzI37k47VJ0WNz8ZpldoF
	 p4oOrCwovHV3EP+N1XyHzYQpCuXGn3yQxAiBNYAyYp/jQ8GhdGa/TBMyqKphyWhCNSYnj
	 WyD4Lr3puWb5QhqTMsP661mxCNCRf7PAP0Sk1VIU8Hw4R8msoC3/NdH24m/sDq8vhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w8nAQJ2ltY3hQoR5Oc1XWGmreJs1w8/mRWHdojA+eJ0=;
	b=AxLokLCMz+NocLL6Ekj586uF00b+td0UGVw+NsiAUDoW8Cq6SH4km6J7y55O6UA2kb1W
	 QYuGICnjDkqaC6gUxMMoFTKXCfS4DjWNCmSR3FP0GjsCoqx2E3ff1ZvKpLaaOrVzOWRmU
	 UoWEUb4eV/XLuUNl9utO685ZUtNzN8ATBVhpKKzUXj7fjm5ePfi9pR+qzKhea6pe7C0qu
	 urOdr9BB42TWnYcE0obLOak2BZrqPWnaj8CP0qJ7HC7y5CBywLTIkOZ99c9jtx8z4uHxK
	 s+/XnOZO/LWkrKzNfY0JHqS4ljzUmDLXdCqUmCbLzA61tAkkGqz2SPMzmyNQWg6vHjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ubqLFb1C;
	arc=none smtp.remote-ip=95.215.58.102
Received: from out-102.mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B062E606A691
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 09:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B062E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ubqLFb1C
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mpz4JMoH3fmU8a0zv3RjCKJ1GyN1D4RVS0ns0BsRceg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798192167; v=1; x=1798796967;
 b=ubqLFb1Cn6lfk/0CqogOkIkra7LvE8oGray1LjrwEHP3JcEHTlrqK3GTPqxjFaYc3XpPUHhe
 ccLljXn2OnumHV56W2z5YbEz7jEsg2oFmMLGfp7nIXlsJgC0r32/TkempQcxyqEU7Vv40s5HUB/
 LF8XmZKvGvBbQLSmOILX28mo=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2378ee3af73e75e9;
	Fri, 25 Dec 2026 09:49:27 +0000
X-Mizu-Trace-ID: 2378ee3af73e75e9
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 09:49:25 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: qiang.zhang@linux.dev
CC: boqun@kernel.org, frederic@kernel.org, jfern@kernel.org,
 linux-kernel@vger.kernel.org, neeraj.upadhyay@kernel.org, paulmck@kernel.org,
 rcu@vger.kernel.org, urezki@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_rcutorture=3A_Avoid_creatin?=
 =?US-ASCII?Q?g_the_updown_kthread_for_zero_readers?=
In-Reply-To: <20261225093608.3904-1-qiang.zhang@linux.dev>
Message-ID: <1ADC64F5-A9F3-40DB-9BB2-284D0F8C9D85@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 25 December 2026 09:36:08 GMT, Zqiang <qiang.zhang@linux.dev> wrote:
>The n_up_down module parameter specifies the number of concurrent
>SRCU updown readers to exercise.  However, rcu_torture_updown_init()
>only checks for negative values of n_up_down, allowing initialization
>to proceed even when no readers are requested.
>
>When n_up_down is zero, kzalloc_objs() returns ZERO_SIZE_PTR rather
>than NULL.  The subsequent NULL check therefore does not prevent the
>creation of the rcu_torture_updown kthread, even though the per-reader
>initialization loop is skipped. with no readers to process, this kthread
>repeatedly scans an empty array and sleeps.
>
>This commit therefore make rcu_torture_updown_init() early return when
>"n_up_down <= 0", avoiding both the zero-sized allocation request and
>the creation of an unnecessary kthread.

Merry Christmas

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>
>Signed-off-by: Zqiang <qiang.zhang@linux.dev>
>---
> kernel/rcu/rcutorture.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
>index 7f1c42e30065..cb4141c8da00 100644
>--- a/kernel/rcu/rcutorture.c
>+++ b/kernel/rcu/rcutorture.c
>@@ -3183,7 +3183,7 @@ static int rcu_torture_updown_init(void)
> 	struct torture_random_state *rand = &rcu_torture_updown_rand;
> 	int ret;
> 
>-	if (n_up_down < 0)
>+	if (n_up_down <= 0)
> 		return 0;
> 	if (!srcu_torture_have_up_down()) {
> 		VERBOSE_TOROUT_STRING("rcu_torture_updown_init: Disabling up/down reader tests due to lack of primitives");
>

--- Thanks!
