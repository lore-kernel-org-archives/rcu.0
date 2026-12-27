Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390891;
	b=KsES4OrXYESzERsvm4nSzXq5I9OASgxShrCeICfceAlPR7AThl9zUsFb5IRGve6TaDbF
	 wbmcUe8oWZFpuKtsL48KSdNbcP+GRFwgKdJsvJWFolwJOykU+03FQl5ifHXEa3txDyF+C
	 lO00c4xuj5tbAuFfzigNX+G5J/XPs8xZpMkH+mDgtWR0hwjVe13SIMpmKZ/Lcm3l7W7Ay
	 oD4u6wI/D6v0F+xoAGD3YmcLu0CqU1gG5RUvKCsRZFi0cYfv73XsGw9mklJl6nhR640RG
	 K6RPiffaQ6xPA9EP3YKxdRxZfRudp1mMoloBwTrlKCn2lw4eX3Z8rCQw9G1GOVA07wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
	b=cWJKt3WkRKcphS7A0ZKCDgRvOBWFj0f9paY1+SpEYpVP6jueH1suai5vbAdQTvCALJ0U
	 xtvxJUIDGwWNBwFZxMnEOQmgUXQ4EOUrVSFFMiabekCOMnQAw1EA2xryWaf0V1zEM462f
	 NhnYL1yyiUrdjLSf1Ps4toiDU8m8kQNRRZaX3KuLRV7gW0PooqQFmc6wHXToPWXSHT3C8
	 k6ilILn/lABlUMff1n+CBqjhlaHaC+C65GDf83Fh7o7IYBSjr0sHNZN+1aj2QmUnfuc8L
	 Qb/QGNcUSoQbZa8fVFnr9+AsaGJaQucMiZAS2IARUkAmoLE3JI6GpU86i+azLevG/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BA0606A320
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BA0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso59877a91.0
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390891; x=1798995691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=TVdWlC1PQ45oSr5oIIlN6sovnj6U67n8EwdjyzIg4Ta/Rx03VqzM+LQfz8ggnIfnNh
         xERdcYYdNJ94lgm+m7MbS/qV2iUgZ7IzYJVd7+xooV1/CA4UhBpa6ElZW1NSzWjnYIOo
         L+d+m4QYKpjwHl6855xWWM2ozAlv6kqxczakXSKEogIjlXCId3L9K7e4UuLpmKEGh8r5
         efMK0FOV+SaItz7ltR+0tMr/AuvzWM4JXHwhn7JAEV6jgt4wiGFCAJMba8IYPvmr/6L6
         Jng/SREfZ3fteGPqXQmXMFGHxAVap0A8L0lmaAxKUz/PwoKYUznzgl/sijVY9waElgjR
         gp3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390891; x=1798995691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=0LNCGxyyx1o8ix0VKl2TozLiaGZPYrCUL0UwSz2oNoEtNZrh2ssu48OSJe5D7KIovN
         BV2OMMz2BymBkF6Znr9a3dDQEr9PNI5v/15KqmU9y6vXufD64PLY/F5lW0R3s931cijo
         bu9g322JHivS6C1xteJxNHaX4+Vb5+7sKk2brCM178KLDUeCI6jHMksnLfcK/oGN650f
         UHuxQfrSGz2+iEG5Hy3C9lWZk8VE6q1QEhX485tTx/5AoBJ4zIjXH7wTM8EL/hBj9Nds
         RHSkFaCcjNbTqcCf+62gQB8DlrCEQ/XCbWIif5Gp8ygoC6tpPGj4Guz9dK2Kdn5byGub
         97UA==
X-Forwarded-Encrypted: i=1; AL+hErEihT27dazz1j52wnwy1BrWn8nz5qGU57vdKf29Dl50URU9pnU/UrkAf1FnqIV8AZ7TSB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmaKlH0m5xed2PWhL3qL/lN7AyrF17McaQwLQzGJrV2ly3SA72
	pJR6MPBE+ou14Li31OiRrBoQgzxql0SZnlwtIFqvy8r9x+puPAOR4H6t
X-Gm-Gg: AZFdTZcjJk+c84wML27kkCIylPpwzqo9bU86RV2WFMAsZ0D1aukRP1HH7N85j4MvgIR
	ZweWS548KNckp6iST5qcVDGCeD7uiPhnBA2oGMrCF47aYt8AAMdGFoBzKo336TmE6vEXBOjwkRS
	V8e7Cg5zLU8RArpobZAvDbFg4oLFUBFrsn4b0Zjmqh0h0eDUCqtYBHvV42pl2BdI/h7EMFoo10x
	iURkcuDECFDqXK92P4vmEA1eVOQaDBKE866CM4WoKcQxoPBPSIHEMXKMhIw2qx75U3Llj9cVh5T
	w/F/ot29JxEWUaaXTcCaBKEvSTPzpFK3SekQJVxNXPkvgYZAtwOZ2Sev+5uZaXQULalpgvXtYSU
	cHoMWnKnZbDYAa2bmUlkceFMvOnLtGCMNn4hNma6yaWybXOqFzWAbovy9G06H/pQU9m45gpR5zO
	1f1xdN/U+PZEqzKd0H+z0HjBA7hL04xfB6tz4GWGakBqI4Q9hXhdE7oLE1rnnyUYNhHAZM9wvfn
	31tuujoobufUklf+NIweNRE0Htfw60tnqWoUGBeHerj5pm73Nxj9hE3PtkmxhTlTN+AFMI/yy8m
	EalyPluRBkJyzUGFkJcukgPAFkCs/pcVQHqYfx0jUihnD/Ptu5cKcjrCeeuy8yAl0j0D22QWZfm
	2SoVZ/D2PEMHSHRL3Sv0VBsMTzFA+AG9dV7HuxP6mfB7BoPWzhwEHBGcltAM9HJS8Hg==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr13338957a91.37.1798390890889;
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/14] rcutorture: Check console diagnostics after in-place reruns
Date: Mon, 28 Dec 2026 01:00:55 +0800
Message-ID: <e6a0555196ce82ab22cc570965d3bc7b51675158.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

An in-place rerun can leave --buildonly in the original log.
kvm-find-errors.sh then skips the new guest's console diagnostics.

Check those diagnostics first.  Report a build-only run only if
there is no console log.

Fixes: f121fbbdafeb ("rcutorture: Permit kvm-again.sh to re-use the build directory")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-find-errors.sh         | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
index 28981007465b..3c87c1974ff5 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
@@ -49,17 +49,16 @@ then
 else
 	echo No build errors.
 fi
-if grep -q -e "--build-\?only" < ${rundir}/log && ! test -f "${rundir}/remote-log"
-then
-	echo Build-only run, no console logs to check.
-	exit $editorret
-fi
-
-# Find console logs with errors
+# In-place reruns can leave new console logs under an old --buildonly log.
 files=
-for i in ${rundir}/*/console.log
+have_console=
+for i in "$rundir"/*/console.log
 do
-	if test -r $i.diags
+	if test -f "$i"
+	then
+		have_console=1
+	fi
+	if test -r "$i.diags"
 	then
 		files="$files $i.diags $i"
 	fi
@@ -68,6 +67,11 @@ if test -n "$files"
 then
 	$editor $files
 	exit 1
+elif test -z "$have_console" &&
+     grep -q -e "--build-\?only" < "$rundir/log" && ! test -f "$rundir/remote-log"
+then
+	echo Build-only run, no console logs to check.
+	exit $editorret
 else
 	echo No errors in console logs.
 	if test -n "$editorret"
-- 
2.43.0

