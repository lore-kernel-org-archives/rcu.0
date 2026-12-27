Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390927;
	b=EWWDeB7ecea/PIoN92vmuLCkLkTu90oKPa8oxVlfZfkuWPXJi4QB6viLy57C/k7uojJN
	 rhK9p74YnFIJp3IglNWshpRdHvo9HUt3kEX2NyKZVQUcOA91dQY+lzw9Yl7qsh9MSz1HK
	 4ZOZrWoDPasw/HIrRS6URY3PPQoK6cGJ/uSz93GN1NX+fnzP69fUFdnGcAKe54EvNQaqs
	 /jemvPnUobSejC9MvlJ83RKlghJaqTVvKcY1YZAlBU1pV2D8wihwgljY+fcB0rR/+l1B3
	 GM2Sn9avFXQbUlsSJsEl9svqIlJnWvVlu9WxhZYO6dlh67FXfYYWahnWAC6gR7XkAVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
	b=rTZvUxFHdPFhyIbDOrV8ZSaKn05sWwTcvZURaym4MKzLVqZGL4Polvqe1rgxKtOe0gzL
	 V0w6W//gMkoifav0dDsgNSOv6aaGdtrL56PpMjSyvAtV6VLjefkpi3IvHTu2lzzIEAWPV
	 jWsVyz7u8nWxnnkDMq6Dl+851JO2bl/6URQBY5xwuDI5erj2TYe35gaDT4aV7T8AG1+oC
	 k/1583l6XYfn6cUSypxBj2UPAEXecVFnyuWw9+0MQVA9LV0Wlf1VStPEG1nVLtDnyQSWR
	 AVi67kTBIeRex+QceHucA7EQegfVjt6hU4qGN3y0gfOKqOpTwSVJyr0s4k2B6c4udVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8262C606A322
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8262C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2236141b3a.3
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390927; x=1798995727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=Yn2Qwe4MQW2pv4Vv3L6+DW3zO99AV2ITRUBYf7j9Ja9arft4opOSPHSvl+8Fu5Rn3S
         YGrSQuDgG65ETr/U+gdcGCNEkmLJNxn3MkmX1/Ft+Oza19hARAs6x5nxOVh2J8K/OtgI
         VXkWyJKpimkJMfo3N5UdpAtHWYbo7wEQgDg1hjSTTPrbwas2/Xle0vEthW7rrAqAWLYR
         FYxwpnRKsRY7V9g1LTS1DDIHeE8/ouu4J6yJU1jF5PgIWGBwuCPvr2XAUWzW6zbQra45
         zF52Y5PqO4bi37jnh698a04uaExP1aj5D3nKBpBDdxFfPCPE20c80g7C73zcF+sq3J/5
         fJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390927; x=1798995727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=uEUCUpyRTcPKeD/qNyu+lbb2HIgvy84kSr/gJkgg66sXzAoeRTUnviPOV14jFTCLaK
         6A0UM6uDARhFNVzrZk2XbkJxsji8uZ0lliS6Bmwf2B/gx8zXwPAtRko9gtch1JtXIO9f
         MKkIqm/3PRGTIrLNmLVBS2TgeySubg+tI2AlavykQBd6BdXlC6GHAke6Nq5u8GLApwHz
         TumtgawZ1tNPMY1A5Db8SxczBVxm/++tFTs7MeNVNpetPE2yuc3weaLuPVU28lkNxC/C
         +5qrV1DJrnTwvnK8mYzoVCeRkAUVFz7iNITsRhRYL5qMPJd6KGmLbYVvYAWI3+nlaINu
         u+vw==
X-Forwarded-Encrypted: i=1; AL+hErEoIk/DJQiS6+ij/TPbEwL9lFeIdsgZubw5eAWx74tASUBb+ikX/UX8P1uZ78YRK8FGGGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJJReVPOjqgeVvEZ02/0iA01AyDPD/F2XAuaDv6ZKoZry1KtPe
	SrfqVoRKP1Z/TGc4pLtwMFL6p+1PuaaznlXvXJNKR0qCogA8tQ+L//yjGxHpt5SW
X-Gm-Gg: AZFdTZckFXNUVMn3FUoLyNt8igb1OktkC0MRRZBM9H+VlT8uXTmyJlq6iajdZbPSc6n
	Xdzqi2JmsuY5QAgErv0nan0xHbUD3/5+ZyhRp1nZNVe0Mve+d35r/j1ykmKQhcC+umRX2foKZp3
	cvr16Hhtx5QuQpenF8mxOKPsHNbkAmrK3MzicEz926EGLqvvFFqwhqW93EhuXfnGyDRJQ/7pvxY
	9nNoJP4HyWGNFRFG4t2nv6vhmPcqanurs+KDSVz/A6AoJeo68JSD/shkYbjnUaVYUmXjoIL5lqz
	gkUAb+XS2myHCtteb0Y+LblhGW7XGNoXeEt9B8Kg2HIYSFcq0QHgu9FI2MNyDTQjPtY17DbqJ5F
	tdY1V1GOO085OgRwgi/KKu2guBqoyyaHtEzmsn6a0P/6dkKL2zKFjReh/LPN6T464amL95C1U/k
	CILQaaZH0AaX1XmN3sw5i8/IYVm8NifyY67fYIgvPVsHSIiw6wR/LlZCIfUNLdD35wmX1bSh4Yx
	f1LNfISFcmQcy7yIwxuzfgedTw54n0u1SaAKYT1XpfXpTu1EIfe/i7is1f1sWWLokr3GH8YrzOC
	N9z5ZIrOppejQhq2soq7oD2yt2i99EM8CxRJ6MgU8IR+inKuVboV1cHAuM8Q48+y4JnbamUwjXB
	0T+smyBoyNGh0tMlwt4GXOVE4HrseXnFUlVX2CP/IXYJBC2mr5IyQF+gbs6kFUeX6XzxwuRP4LY
	K+wbgiIVNzylI=
X-Received: by 2002:a17:90b:55cb:b0:3b9:6981:a244 with SMTP id 98e67ed59e1d1-3bbbbbcab1emr13580437a91.62.1798390926620;
        Sun, 27 Dec 2026 09:02:06 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:02:05 -0800 (PST)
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
Subject: [PATCH 09/14] rcutorture: Require a single successful hazptrtorture verdict
Date: Mon, 28 Dec 2026 01:01:02 +0800
Message-ID: <a837215d0af56958931a9411e71fd89102e5bbd3.1798390398.git.kunwu.chan@gmail.com>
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

A stray SUCCESS line can make a hazptr run pass without a verdict.
Two concatenated consoles can also hide which run succeeded.

Require exactly one end-of-test line from hazptr or hazptr-stack
and check that it reports SUCCESS.  Allow the printk priority,
timestamp and caller fields.  Print a summary on failure so
torture.sh reports it.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
In patch 11/28 of my November series [1], hazptr.sh checked the
guest verdict.  This patch moves that check to parse-console.sh
and also rejects duplicate verdicts.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com

 .../selftests/rcutorture/bin/parse-console.sh | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 8431eb509aba..063b3a00f18c 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -33,9 +33,38 @@ then
 fi
 cat /dev/null > $file.diags
 
+test_succeeded ()
+{
+	if test "$TORTURE_SUITE" != hazptr
+	then
+		grep -q SUCCESS "$1"
+		return
+	fi
+	# Accept a single hazptr result. Strip printk fields as in kvm-recheck-nmi.sh.
+	LC_ALL=C awk '
+	{
+		sub(/\r$/, "")
+		sub(/^<[0-9]+>/, "")
+		sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+		sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+	}
+	/^hazptr(-stack)?-torture:--- End of test: / {
+		results++
+		ok = /^hazptr(-stack)?-torture:--- End of test: SUCCESS:([[:space:]]|$)/
+	}
+	END { exit !(results == 1 && ok) }
+	' "$1"
+}
+
 # Check for proper termination, except for rcuscale and refscale.
 if test "$TORTURE_SUITE" != rcuscale && test "$TORTURE_SUITE" != refscale
 then
+	summary_prefix=
+	if test "$TORTURE_SUITE" = hazptr
+	then
+		summary_prefix='Summary: '
+	fi
+
 	# check for abject failure
 
 	if grep -q FAILURE $file || grep -q -e '-torture.*!!!' $file
@@ -60,7 +89,7 @@ then
 			if (normalexit)
 				print sum " instances"
 		}'`
-		print_bug $title FAILURE, $nerrs
+		print_bug "$summary_prefix$title" FAILURE, $nerrs
 		exit
 	fi
 
@@ -133,25 +162,31 @@ then
 		}
 		}' > "$T/seq"
 
-	if grep -q SUCCESS $file
+	if test_succeeded "$file"
 	then
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
+			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
+		elif test "$TORTURE_SUITE" = hazptr
+		then
+			echo "Summary: $title expected exactly one successful hazptr verdict"
+		else
+			versions=$(grep --binary-files=text 'ver:' "$file" | wc -l)
+			printf '%s no success message, %s successful version messages\n' \
+				"$title" "$versions"
 		fi
-		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
-- 
2.43.0

