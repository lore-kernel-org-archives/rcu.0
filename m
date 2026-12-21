Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869547;
	b=DU0SyKnJrLhnaLbHBtUrNgp10fNAtEWvJvt6HFoT7v1XGf1QJUm32el1TTpDrt2PC/fF
	 grNq/wx1NhCMrwCUGQSmnQUDr3+s6KzUo0XCIu7EWCgQGcxDNzX1C5/CDpt2iwD24pYvu
	 2L8wAcJe7vlUHx6WspI6aBNp5gRVshYAT9bd/k9oiNu+w8gv/b12oEG0NHNssMdMfeiwL
	 C24IzJpinJlwAf5rKbko32LwXjOLFzQWvSZbXmt0KBg58cIHXndc+4tAKf4LWqiY7HOVy
	 8MPqOZz+SGzu9918ZoOYVXsfsvtqVEVc+R9Bh3+KlyuQScSw4Ohs42xSe4q9lzEQs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
	b=ulnfX1+QZ1yml+EeFfkdvEE7PEh4HyUPQMp/zZMq3B3tSyf3ru3Di0AcCEqkFBWIMBI2
	 K1GOf6P2QzZ1cpJbEQBbRQPe+FAeibw6bA4kh0oymG8ogxIkFpXYrOpS7EQOQF09mYMLb
	 TqA6fs5yaGTws3rc1JzXNjkTGc0HwO/J/qf3Ri2obHn0xM0zFh09WJrZnIEeanWe/wHbK
	 RBd9DDAnGkaaZOMyygTp9lrASu2A4Mgh0s02Uy1c0O/DIbK9kir9Fwzs8Kgjsg3/zaShl
	 EmjqwBuccX1TjeHSXBS9vcka8fXMOQcmfUtI1pnKRm4isHH3o70/8xUtXQTf2c8TYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTacxn2D;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105B1606A336
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105B1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTacxn2D
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e647b688a3so182366b3a.0
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869546; x=1798474346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
        b=PTacxn2DDt4hBsnSUytwLGlWEwG/CkLTEtSyCWzeUX3E1uvWLVSJ4Qi7j/b87FSozh
         nECjFmmljK3Kk+oQVP9K8tecMyDtV2+y29HG2KEBxSyEbqiIHBxRHLNdwJx2k7kDQzof
         GdBzYHdZbkOrUyD02+aN53rv9K9upSavvmyGIz15vEsc8FiVMsJuuwwMfGub1JbbQKsK
         QaEk3gedSYhbm7tqBLuylOd/D7ymHUl2rqQZ8OX9AxwEO5RbQ0vCAVjpw3iRtF4fT3tR
         5/34yAGZ8PSbnp4BxevZl3szoK6miYf9KuWSwm4/a06nPQ4pE65BWXdxNbliq5tPjhpQ
         o2Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869546; x=1798474346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+0E0O5+yG8flbev/o5prh+6Ny8AG5HDCtoPJbo9aW9w=;
        b=qTMz58zh2Upxx5PMUHzOWQdn0Se8NJyOx/Vi7QgI7qbZnkKmRMB+aiWOQfSUt6V53T
         4Hbbfk10ghyGdxwVQjmIeBW6rjtvrLz97fSvtcW0AdMmOQEy+tOgEQ4R4ZkU1L7c3xEC
         W/tz3GICGIdHu06mJVK1Y5foNU/XiRp5NEBEO0RZHYqGlEGTX39WekQBSIHu4lFlMces
         EpRFi0JR1xyjTALxxs7SVPM8qAvm+zYl/DbgPDopV82/52aVKAdjO1ewBDf1ggj53+w6
         Pyyq8w5lNBDE2naA8Tv8YQ4EUwCg6JWEry5JBDJTkJAOfnJTX9hTIv2i3gTURZQt1XY8
         cVFw==
X-Forwarded-Encrypted: i=1; AL+hErGBj6wWke7+KJjsiXb9r+aYUDuXKf9d4hMZjfQSwJw3MuaQjCsaQLiEaPJCdgfc8MWd6kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4KDuD6ShydjYNoPTFAwVfWolLg9ru+pbBduYWbbCojia/vNgX
	GVnE5zoz+QzHw88KErx7tBxMT7JLF1lnuMHfwDFcDURmk7XA2uHzksmU
X-Gm-Gg: AZFdTZfFe2SUeg2tVU/eqyjdUmbN0yT17KDTO2EiD9ZaX0hW+EEp8HvdtyCVl96g9ui
	EFCJKYaNd9N/3shk81yMA47LJXgcp9H25/LuRatgBLcMHiiskx/PjT1rcvlZh94yMi9eqEHCevR
	/R8/qTARhHjouwt4yS/bHDeRV+H9Gs0lyPtflZi9tnowOiBf9BFswcrTQh4S31rL51Xl9vLShLn
	fEFP5JKf89CnnopM6arUWVTWvT0YfnmMiHibGz+tMq4+dACuy8ZPcWrDRHxlOiDyqZBj3cQKL7V
	tgaA5nG4y+eViUB2nys7w42mBvC6lrdSOAdOxOJ9QcmH7gw1UxktKIYZHSY73OXugp0aWcfkBvE
	TgU4UTP80ShoBk728MfJMGcAxeqXSjkDwdxcMke+hf2TUDi7hXf4bAkHs8qTyEHm7JizM7s1Bov
	Dgs4kxI+7yzvhPZqpKcBOsiogNHY1qsQOMIDwNLJ3jpyza1C8t9Xeopi6VAu2KqcuSUrBGMdUrt
	UxLNSm/YjlEKI2vJFjWWI+BaswjIJtPYHS4m1EI9s+BtK6yFEjA4JGGm6YrU8TvJ6HC+lVojaHM
	eAsPKT/O9j6aJTjgiQPUv4N3NiOj3CaMJYdxn07xuCKXi+o/lPSUeyQnm4KRZNmDjrmBTjGTAZm
	s5kqwzrZQisI3MGqLh0OcIydg34Gi7eQZZvG8dKYTSM1/PiidajRqICj1NCcbF5ByVFFF+TqDlB
	sFOTt3bAB0e08DdfDYwHWrvqxs+72beg+HhGfXzVUt
X-Received: by 2002:aa7:8894:0:b0:8f2:2a2e:fb1c with SMTP id d2e1a72fcca58-8f26f67b825mr263343b3a.24.1797869546349;
        Mon, 21 Dec 2026 08:12:26 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:26 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 8/9] hazptr: Fix kernel-doc for hazptr_release()
Date: Tue, 22 Dec 2026 00:11:22 +0800
Message-ID: <20261221161123.1111643-9-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

hazptr_acquire() takes the address of a pointer and returns the
pointer it protected.  hazptr_release() takes that return value
as its second argument.

Document @addr so that kernel-doc no longer warns about a missing
description for addr and an extra one for addr_p.

Fixes: a14327baaeae ("hazptr: Upgrade kernel-doc headers")
Link: https://lore.kernel.org/r/20261104165504.2430480-8-kunwu.chan@gmail.com
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 include/linux/hazptr.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/hazptr.h b/include/linux/hazptr.h
index 0fb086bf5548..ad8872827d01 100644
--- a/include/linux/hazptr.h
+++ b/include/linux/hazptr.h
@@ -313,7 +313,7 @@ static inline void hazptr_release_debug(struct hazptr_ctx *ctx, void *addr) { }
  * hazptr_release - Release the specified hazard pointer
  *
  * @ctx: The hazard-pointer context that was passed to hazptr_acquire().
- * @addr_p: The pointer that is to be hazard-pointer unprotected.
+ * @addr: The address returned by the matching hazptr_acquire().
  *
  * Release the protected hazard pointer recorded in @ctx.
  *
-- 
2.43.0

