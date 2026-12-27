Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390887;
	b=Pv4WiixDyoK1eZJEEwJzosRIqz5MHouyQn1jkb/23y/GT9spK5/buqSoQt4ByFetVTbl
	 /WshF8PuEK+4/UbBPBAgZwnuzrbPozQSJZu601KMAWp44lV1KcOjIDuwsZFit3XpKUi8F
	 0cn/W7GgLCH+qXKejzEUypzaGiUi/RGxH8nxoQgOfsDQ7JQfznjBd9kw7CmcqseHu0b0b
	 dyhyzs96T9/N9UDpCOSIpVSq/+z7e/DD8yK9a+/+/P+8YwsaLHeFItZ0lwRVrSUdw+dTT
	 L+WFuIG5yPsj6uxFzpS2lT7Y02udjM5ljSnLRow9WamPHsZOOT9MsGOl47lgfsYljWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
	b=NS+LD5U1KCaior+a3l+vJ3ODtcMd+umQKapOsRtmfd1bfowmnv/YQCvndhsQDYpcpXnB
	 TTJJ4ShGUko1xGESZEm/6ggxxHBpDrDX5p3tLq6rSz/W9fVaslXMDNxtdfFFKIM7eltKD
	 CxiZtH3Ibp+gKG8ApSzH8rmCeQhuSNWxkbC8LLaONdeaeBUism25Q2HMbiCZf3OFddPvJ
	 KFHbmJhV00rriLA1vXzyOFDHz8FfsbYbvkIuw50iqIGb/t1YcPyzBCcAW6u49G7xlwgKA
	 eCdE+RJcSHZwNI/hbjHXPVrcBB8geiQ+5wbyFQHuIsrI6wkimmoKG90QHgJ7pb3AwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA70606A32A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA70606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso2841348a91.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390887; x=1798995687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=qoL7vGFcfm9F1S006LIdeY9SLGd84U4OJOEsl7C8/SZyrQTg5pkMHDpziYf9C2Qqw0
         06BNI6XCvgLSlNBI25NMN1sf1jZ7nqngTYNXn233d4jctohpTmywXvC0OyXnT+XEHmQs
         0nqsfyu/6dA21Lb4KmDfcN8Ss5SY+YOaYOfOPQDqMB6YzhQf6bejJiqXsw4O5fMJaCd3
         oHd2l0/UV3VstA6qntJMwLM+4Mt75mYuEWo3SL9ocNjDe3NRwYcUQGKLFtfKNtRWADOQ
         vEPnFqUDdUG0YgPdwrhD+qnJV11WIWLneylj1NozCNgoPJD12r29otBC19YYNafoM8au
         bbhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390887; x=1798995687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=idnDXHLMNYjRpr3s6pyz3qeJIFUU02rZYYtqc8gs1cWj8zgOcpcana9phteE8J9pQA
         jjQLUqljAmMDKjdi2RQlOjfHRY1ik+VJ+rlEUHVFcAwqUMI9CkX7uESdpxrspkW52PE9
         r2VBI9rfxumiNMZ2eOMu6kf7dvDew+5I5/lVignLrNzcGKC7Q/mRUha+mMdxnBMq0kGb
         19la3oS4YjoeJXHNRWYILjZ+C3/vcX4S+9P8j67OoOnx8oYjG9kt02IsyRGg8cMUj6dz
         O+InMZcxTNWRbHuKykgYiszTrxv74KTMe9nb8VTb7lqA91dwC+9WQM3uorZLHBQmVR/J
         Mkbw==
X-Forwarded-Encrypted: i=1; AL+hErHRQW4WrZ/iQeqfqRm2IQynrgP4AZUcjupu5g/bqZREj1RXiqL+KwHS58otocK5Ln/nMcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDMTNktkn5LACNwPfVVEUyxc/dq379VsGjB/86rhf0GLMUC7Mq
	zqnXZx9VVtxKLQEQjABe4jQ7+Gnka2WNt9/M5+nF9BpQLDNVll/lGlcu
X-Gm-Gg: AZFdTZc5amV+MM/ozBgW05tgLhG6Jtr+Rwl8bvvG5mlK2VFBKRbv1hGw0qa4WEQvV6l
	zZxhUOEag/lfg/3OwIAYygF324vCyJxRFEaNuvb/z2t9mXVFLUIdtGHUD9NYN/ek21FaWG8MRZG
	cTNdIo5cH1Y8MCkNEoI1TEKCUiMBLB4Osv+DCotpEMUmZx4cLrR4Uy8qrP1gE70126k5Q1XKM5V
	FX2XRW1S0OVrtlsX/F29rnXN7+JJniNSdrUz1ZT9iUSqQvZQoDWXa/ecz6TLEFk57zgAKOCvQq7
	GFgWQ4fgy0Do5mVfZB8bwDt7hLZhg85c+yU1bSamkXrfvHpfe3Ygj1PO733aaeQZOutM2wR04L9
	NZnUTdCX154t+Dh88qcgEKiYdyHbA4/Ui5c6p2kXkVBkE1P5nSGks9SGcvnJQs3nnlj5nE4C33D
	7VE9Y9OrFKNTB8wLxiVb8ZcM6+S/ea1KhGcSFyQAyMESbcNAHxUBvUpmYTrWvjHZR0nQJHr8Oi1
	0aPbf74FGoxYP0LgSkIE9gTqm/sJwOwlTNI7taZmkd7UbWNLhk4tPvlzoZOauYAF41Q4p04b7gr
	iybJWuSXaS50q5x6eEPwEDJMzLPlJGnnfKlgcgLWxw2LLTFRzDD99+opO1HxAtQTEInhuPTUwqC
	6doREyUTSsedIHE7stRYSwZQ9CjycesvrQPy7UsnV82rJKDOQLaQw5Pf2FJmjcH7L0Q==
X-Received: by 2002:a17:90b:1c84:b0:3b9:edda:ebb7 with SMTP id 98e67ed59e1d1-3bbbaeb7b09mr15252286a91.7.1798390886589;
        Sun, 27 Dec 2026 09:01:26 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:25 -0800 (PST)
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
Subject: [PATCH 01/14] rcutorture: Wait for the QEMU exit status before clearing build.run
Date: Mon, 28 Dec 2026 01:00:54 +0800
Message-ID: <e94af7f8faa4b128742fa9f6e738163eecdcef3f.1798390398.git.kunwu.chan@gmail.com>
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

The monitor can see QEMU exit before the background shell writes
qemu-retval.  Removing build.run then lets recheck read an incomplete
result.

Once QEMU is gone, wait for the shell that records its exit status.
Skip the wait if QEMU survived a forced stop.

Fixes: b674100e630b ("torture: Use file-based protocol to mark batch's runs complete")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-test-1-run-qemu.sh       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
index 76f24cd5825b..b6e9dc3f24cd 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
@@ -55,6 +55,7 @@ echo "NOTE: $QEMU either did not run or was interactive" > $resdir/console.log
 # Attempt to run qemu
 kstarttime=`gawk 'BEGIN { print systime() }' < /dev/null`
 ( . $T/qemu-cmd; wait `cat  $resdir/qemu-pid`; echo $? > $resdir/qemu-retval ) &
+qemu_waiter=$!
 commandcompleted=0
 if test -z "$TORTURE_KCONFIG_GDB_ARG"
 then
@@ -180,5 +181,12 @@ then
 	echo Unknown PID, cannot kill qemu command
 fi
 
+# A reaped QEMU can still have a pending status write. Avoid waiting
+# indefinitely if a forced stop left QEMU running.
+if test -n "$qemu_pid" && ! kill -0 "$qemu_pid" 2>/dev/null
+then
+	wait "$qemu_waiter"
+fi
+
 # Tell the script that this run is done.
 rm -f $resdir/build.run
-- 
2.43.0

