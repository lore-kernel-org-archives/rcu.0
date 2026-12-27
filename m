Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390896;
	b=lRr724FV4rjbKkLSMmmAOgdPmSGz924X0F2rE4wKtVeJx5AEkWiyOrNqMxBiCVkslc2Y
	 7eYGkbA0C0hCeUYEkyhbHWqkI4WGXFilUd/PP53KgduceHjrNb7R5QqYnJb+PATKdDk/d
	 pDbmW6oY8nz13gchzcyUjdMfw5uP93F9XSgG0Yh+DUfe7Djy8Mv3MZM0INRmSmOTxnxe3
	 S3fj5ysbFzhJL6xysnaCYYOCb/gMucgX6LleEsZygpekpKQ9CAyfA9Agv4XGVkiz8Jv3F
	 7Re31cPXKhSHGuhr4Rf4VUiUpmtkSvIXuD6H1x/Hw8gcnwjUK6SSw3ef7YmlXk1DRdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
	b=ZfItRU/ej5DIhugHCpSDJ/6UhaMX8UpFIZE5Sdh3hyT0SyhKwfPUzcKa0ZMrd60dXSqi
	 ihMJ+Gqa/Ey20tdx/W98xrV5OC+UWfz8YBTVZTPBDJrBKUuoveSstO+WG7YddxjXDe3B3
	 gO6ckDRJdrqA6zw+PoT7cXeow8G26fpNHjyw1vOe6eWLrKp88cuW4X0O2Vn1r0wpbHrCP
	 mc7TAjrm7RnMIH5Jys0Cn7meRnUb0z9V+lyaVDx7RhLH/Sjx0/AMdC0tnTkAfVQhvzIb3
	 4cmY7ISKmU3RJo8dNHpJp+SLo0hWSNWxPMtI/IqRqCgW3OBvcIR2wuXII0zMMf2ZTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CFB606A324
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CFB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1399857a91.3
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390895; x=1798995695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=ftrlkrdp0wSqNDBnuGaOoUh0Mvv+pzqZ9FD+qo4PsSBTTm4ABgQi04mvCx+B9ZV8NU
         oCN3ck5ArBCBcZsAleT0I9YSe9L3VApOMo1i5MQ/IJOCe3iM/x2j341SI8wcjFuC9n3D
         E6T5N244t2hmaPvNvpPDcIj0yiwtCYuzazZ8BpRcFYTDHQKqevD/h3HSTY+bPw1FIGN1
         l3fmXcBqQmLmLnRaoLjSLi4YGd19D9QrUvZueUFZVy1rywLJPI40fyr6NW6ZX/a4I6Ph
         fhzk2rMiL8LkWGX9HA+LCSTC/esr5IWtJKYsMOEKUSmkqm6s5wEkGDgoT//zJZsY8ykS
         /Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390895; x=1798995695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=ra7PAm2ugLKfGi18P7de98KpLHGE8nXJz73GTRALNgCVR+ugY1PbBfvpALg6Fwm5sd
         F5frEMh31u/XK3xrLAohTtdZc6RO9VMZgMRtK6DlOELsB1voIyLAc2nuKt1jR6rCDzmR
         Kz2REitCpEwhJbmiWX4taM+vSlrjmebDIQK9UC3nDYUlTEdY3JKKv7MLQDHEIbQT9rfS
         cVAVZ05NqXiB/f+S4qe2192BMO0KoVTQU+TplqrAk4SPHjF3TTtduh0iEf3+GhDALKzq
         JQNVC8Sq9oAOpUDEiztKldLvpGaiBeGaevIb9OvbrfId9mfY7j1/il0qxFOsRmANn2zL
         gpLA==
X-Forwarded-Encrypted: i=1; AL+hErHlEBj92DXJcbqrPrNSssipjbTcGfyqI4bl3ZwcTP2MOLNdLPT/sqoftLkIFszh13O5uXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0W1l2H5MN4KQMWpqiKBEz+lTXO2e5uosPhoyxGBvRAWcheZAK
	fnfwnFwl/cfRUps+BwxzIAPVv1MwfPpsv8UUnY4zmHXQhOgghutl1H+i
X-Gm-Gg: AZFdTZf6lC6h9CJx4gS4rMQAPQjkK8WEdnwrtOUKw7kA2qXvlLloRAVjsSENeCD7nSS
	NGi85vHm6kfVGTcBhKQF5wf9NOeEIF1uELXjUUqRQV1Nn6qjDrt/lF5F6ZFnsX0UxmLaEsQzD/T
	MZn/HMZYVyHtrmuiAXvip33e0qmkAnP/ZXEml/S5zImMhdEAhr5opTsW9YZnIWySg9wj6Yvob16
	jl23Y/AWcSQfC0fN6OaK2X64OfTk2XqEvWYOlrRznuPt/gWhXcOVZv/dwax5twD0pYHUxlV0jL5
	DjHegxa5BJfpodb8xod0hGR64VlDTTIE+e/eUOWt1Bb0ENay1psg+Hb+5rmjVpvBIOZeRXUMSvL
	2tG+WB0mIscf+9L0g6ehrccV9PjzHxavQTmK2CdaM7/cxd8ZkRZc74y/kptYY6SHvfLDrQU2xvV
	d+22tO6sfNw8gd7UCiWgS5AK2bcdRsrrXbklaVcdGklD+bojDreFeq2+SL5xd2BU5KpXGsT0Ff4
	Y7nAFWo/xRm/Y2/Xyge/kIftP8KHS4t7x/4UBDARoobjLA6RNtbsp1S3F4SJ+UEfurwXq+XldrM
	QLUpDOhaDK80aC9RK+7kS6uyfEdWV1NBeJPWArfW5TF0620qt4yeShlQMJ9jZzmb1ZwcvVtTMdT
	BDbOmENT8NhCchU1vdB5XU4iFSEBW8/d9YcJelQ9NpBOxMiJa2+9RIOhiQWr+EUOsoFjw31F8Yy
	bfuAR6NN9av3M=
X-Received: by 2002:a17:90b:4c4d:b0:3b9:c3a9:6d6 with SMTP id 98e67ed59e1d1-3bbbb7e0186mr13907157a91.65.1798390895107;
        Sun, 27 Dec 2026 09:01:35 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:34 -0800 (PST)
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
Subject: [PATCH 03/14] rcutorture: Propagate kvm-again batch failures
Date: Mon, 28 Dec 2026 01:00:56 +0800
Message-ID: <c554077e9345cbdc42e44c0f8f1e3133e7cb0d84.1798390398.git.kunwu.chan@gmail.com>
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

If a batch fails before starting a guest, kvm-again.sh can recheck
the old build-only results and return success.

Stop at the first failed batch and pass its status through tee.
Only run recheck once all batches have finished successfully.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 tools/testing/selftests/rcutorture/bin/kvm-again.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 9060b3dc8926..5ee19e98bff9 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -247,6 +247,8 @@ if test -n "$dryrun"
 then
 	echo ---- Dryrun complete, directory: $rundir | tee -a "$rundir/log"
 else
-	( cd "$rundir"; sh $T/runbatches.sh ) | tee -a "$rundir/log"
+	# Preserve a failed batch's status across later batches and tee.
+	set -o pipefail
+	( cd "$rundir" && sh -e "$T/runbatches.sh" ) | tee -a "$rundir/log" || exit $?
 	kvm-end-run-stats.sh "$rundir" "$starttime"
 fi
-- 
2.43.0

