Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231216;
	b=ypUeXO40KaVdmo9i4i6ealMj1C3ZO8gd3LVtaaAGb7r8v81r6PkD6tlWwwIp7FLA08Xv
	 WYJVVU3+7b0yJBK2eJmPazTxOMs6ryme2B/Di583aKSBNCFOWtXtfxvx+0dvAZjwOgqFk
	 PlFo/0t9efgsLz+l6PiSIWYd7S9Tek3IkyVX9y9sdiJfam/SWA6jZCuYZk6KOcUP0/StL
	 WzTIMI0kATSRGd+xbq0dJw0kKS6WdG2rhI3oJDamQICJgN405S7rcUG3U2d4LqWf4opO+
	 FIEu/R+A6ORx5nja/A+YmUFa76iY3TJfK1cN60E2fZTX7UEQI5sMBEGIXpH8GW3/9ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231216;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Vvl5XBi9sxvsXQxLRjzxT9LvKUoqOiXFwm9cnw/fmm4=;
	b=wrXM6kuTGQ31eosMAhGKdMpb1OWRBGM/lslrexmYSMqwlilyHvzHrwaoBySLJcFcNLSB
	 N4US9cmm9VdFJ20o2COYr0zjqF7POG+ZIoDU+ujxN7PhUls9At03QiQD2jlNXdBs3J2XT
	 WcBiCCtHRh39fEEasrPtlBueOrb3Rt5WOrBcTAt6Eo+BZRIK8SbWXkZ1HYA3taYKGuo4J
	 NvCK36xF3y0PPMeRg0YVtumJj8SAAU53908drONx7oReZypJK68K/8/WX5ClRPiVJWp/X
	 CUPRK36Qgf+8xKmkYJHEK16sayh3CCTt8iPpg55F7lGZsNcWYsmdLyvFPxylPIC1xXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Ip+zND8L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.119
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020119.outbound.protection.outlook.com [52.101.195.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA6606A33C;
	Wed,  2 Dec 2026 17:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Ip+zND8L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ikQVE7qGlgJ9PmNkDxLUDkYF81TZDk5gQT72iNYVChIYxPxYDKSdlLLRBVeR5kNXf5dCAcM7FsYSfviKOXwlX/TcHJVgO1+SOY/o5/fYXnU9cHoUkGxIzDohBGJ1qscGRpSalraFp3vwaTrXquDnCwvPq9tDvV7JrrJe1x9JwoiN5nOkz29WXi8q3TyEnGFmC0ccvNgVs5/Sq59qTMAvgNX31veAMwklnTy7fcRUQBYa0puxhBNx3movi2gY78aFWn2QVA1G2RKQomZTJIvsd1uQhwodksWmAH5lo1X42kFOhO4TVEqE1A9ZHPmy3lSti2wIdrW6/+4agJsvYwETHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vvl5XBi9sxvsXQxLRjzxT9LvKUoqOiXFwm9cnw/fmm4=;
 b=F98NiDHgSCCE5ZqRyYfFPp33fPVoqUSofARyRwOr/poS9QI9yaehrbuGRMkwMVbG7bLMNRvbShupFKRR00bb757tehkE5LVlvGLKu5dyfhFrRS4XXpSJh3A8JJLQGUAyV8l1jVBSWTB17Mk9VSMzcaf8yxGSMVX9oxvCT5dTXU37D0UEUhZBGkK3nHUIBprM0nw4kXiPgrMBX9bDdbKl+EAhaN6hprNeaJDw99Z7OMg0ZiRYFibVTb2Otl9lk/SIgxPUYo4Xc2S1vMg1cZkNbBJPagpZLQhW0OsVJ/Sf0M+X67nkcGEZiUZmYpIAA9SHtxerYYTskTasjnx6azt4dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vvl5XBi9sxvsXQxLRjzxT9LvKUoqOiXFwm9cnw/fmm4=;
 b=Ip+zND8LRYoefLMwPFAhOGMmy96SkMALUf9PRD/649jWYxtgrCzRuCIPRwGEsxTS9CZRhBXcet8w4cl/jR34t6o1wR4CMip5Cz/fjhV6FkNbXvfdqXqXpKDHJj4+4GABVtKpL1pBaxDxJBFNGsseyvS2Xqk0/wCOOxHpzq9ndkA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:289::10)
 by LOAP265MB9031.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:493::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:06:52 +0000
Received: from LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 ([fe80::ebd6:df88:f3f2:ddb1]) by LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 ([fe80::ebd6:df88:f3f2:ddb1%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 17:06:51 +0000
Message-Id: <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
Cc: <rust-for-linux@vger.kernel.org>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: "Gary Guo" <gary@garyguo.net>
To: "Philipp Stanner" <phasta@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Sumit Semwal"
 <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Matthew Brost" <matthew.brost@intel.com>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Lyude Paul" <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, "Boris Brezillon"
 <boris.brezillon@collabora.com>, "Yuvan Shen" <yuvi.shen@outlook.com>
X-Mailer: aerc 0.22.0
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
In-Reply-To: <20261202113914.1660411-3-phasta@kernel.org>
X-ClientProxiedBy: LO4P123CA0080.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::13) To LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:289::10)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB6054:EE_|LOAP265MB9031:EE_
X-MS-Office365-Filtering-Correlation-Id: b1b3144f-6171-4406-9035-08df5096a932
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|366016|1800799024|23010399003|4143699003|261009223027099003|921020|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	xCTe9sPkriGdN6BPDs6ZhNRpDqxuAW2GN/zVFEEFQjfU+t1DlBZa6pkcZV839/jBH3hwwBuFcvcuMKy9Cuxw+zNcHj40WZxktp8UTUiA2veSdqLIrAE3elWjgrNkXw+KlIiCde+qcnic47Ly3eiIsDkMNqfVwJHFLF8cvQRIJQz6iWQ379xNkR5kYYAZwfH6zDs4D3sB2/JJGb0aucPoRgjVsnd6JFAfopJAAdioM6E1t/rzr4PanFDJbeDbj3tv9NEWuvQunRkG4lT7GcxSWm7wqNb9uTqZbsA1g5lpuWff4VUCUx0+CanYfjkoA3cWivK6hxDCNn0xp7bIj6ijAZnh2aPsb2PARLHCiJpCoWHs3onArl934tozn0JxdU6mVIhizE+KrbGxnSRM27zhkP7w5bR8qchaxdK/eQ7nPKXrBgu7kbQu+fT/JUzJijeNPgSwyVK875MNo4uYjLVCpyowMjAAgJNCu3V5UQKUVvhkpVPVM54p4UV0b/4E1otMYst/8Sp4EIbD8yj7v7TFmdVALrbB6+msWlQ+oXJkvWWn0gCZTLZY8BOKU+4NfcdGkXKL84a2WhISKr9e71EyMq1TxB2/C7XpkB34vCC+3kPmKCnYOQ3mm6pWdCyBvfg6k2ZpgrfHCWp1WPAQLCnC4sPG01EQWzxuRfIX1wAw9eVfPSdE+/Sapjk2jLdGehJHPpKclIJxgF/05zJ+5opjTA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MlNKeXNSaTJKWDFHT3kvR1RvMmVsVXFEZ0hkOFgzVkQ5WUdEN2swSzQ3bmlm?=
 =?utf-8?B?Z2g3NTZIdE5LdjZvcERrRjAyNTNEN1BVNlNWdEJPMEVWZzhLMkRteEFWenI3?=
 =?utf-8?B?ckpHbWl2RjlaVUNOMnZabUREaC9xNFdhd29uOEY0enNHeWJwc0EzWmNhK3Uv?=
 =?utf-8?B?OHhtMTNzdzRld0dtU3R3aDA2b1BEZURIQlpDOUV6Z1ZnSnVmOWNxRXNwbGJN?=
 =?utf-8?B?UGwrMTFFMS9uTkwvVTVEMGE5K3NjdDZFUm9iTUk5czR1ZmhRczZ4VFJzRmlw?=
 =?utf-8?B?QUdUbFNPYWlrVGxzRXhXem41bDRNV2hXZUY2UHlCU2pGb01VUFozUW9aSCtx?=
 =?utf-8?B?ZUVldjRLMzlQcGx0MFdOR3ZoT3JsdkRFNllVTkg0cWxTQ1J3bjVQSWVlQ0Y2?=
 =?utf-8?B?a0dPd3pMcEdNaThTdHkyZUtlRVBUV2J5WlBvc1B1MkIyS0xwMXhmRVpEMTRo?=
 =?utf-8?B?S3Jmd01HRWVqdEt5WE1LNU14bmNraEhaYVVTYWlSajFOMFRPYVpQU2xkUjR5?=
 =?utf-8?B?RUgwMjRtV2ZXeXlnaE5PZGdwUXhWZmZxUnkrYjAxTnhUM0RvYjVlVTRRbmZ3?=
 =?utf-8?B?WXZiakxEYkEyODlabUxJM2hLNVdtaTNmOVhaVFhWTHdtK2MwdWVjc2JNbkZk?=
 =?utf-8?B?dlUxMTJSanFEdWsyWTJKNUNXdmhvUDR5aEk4YkNzQStvZ1llT0xnRkQxdDZm?=
 =?utf-8?B?WlRQUzBCczZLamQ1UHFYY2RjZU5xMVFJc1NCWENxZzBMYUxPWTBaMHhpYTFl?=
 =?utf-8?B?QVVmWE5FN3FKNWdlWXpUeW11R0xqdUpWTVdtb3FVM2h5dHI5VzVSYXNQNDYy?=
 =?utf-8?B?Uk9wNzIzQ2t0NkdrdTA5QnZKYmpwR21OTStKb0xVbXA1VXo0WVIxZENnbWlB?=
 =?utf-8?B?emIxY0l3VEpCS04wcG1NSUs2cFROKzdKZ0dRc213ZVFjVjJoNjc4TEE5OXU1?=
 =?utf-8?B?dE5wVm50K0ZZWW1ocC8ydGdLdXRMOXlHT2dNRVJQNktIU0xoUU4yY3RtQStr?=
 =?utf-8?B?c0ViZVhVMHhwMGU5dXIrYVVGNGxHRmRKVzZzL0tWL2N3UUZpL01xcHNwZFVH?=
 =?utf-8?B?OVNEVEwyTDh0UmhrczRlRUZhQ0svQy9WU21BS2JqazBDNHJ3OWlXd3FJVUFn?=
 =?utf-8?B?U2ZzYnRTbUZ3TUJVblFYMDJsekVMYmJ0Q05JRTNtRWJPaGpOQ3RrLzA2OE9Z?=
 =?utf-8?B?ZEFWNDRjaW5tOVkwdGRhYktIWVQrekRLWHBDbUtaOGxoWFZkNy85QWlRRjdP?=
 =?utf-8?B?SFc5V2tGVEJXeFZINDdjb1Y4Zzg5dVpLYWtMYjVYNWgwdW1UYzloeVdqTnMx?=
 =?utf-8?B?YzZOVm82eTYxT1R0T1FoSHB5a0NuY0hyd2VSTW9SVTZqenRPL3dWNEtXazdE?=
 =?utf-8?B?azdta3lMU0toRnd6NGlOL3pZbVU4VzFFTGIvRWVkZldsbWxGbDdacGhGWVUx?=
 =?utf-8?B?K2xrYjJXRmthUUc0UnFtNmpSeHdHd01yVk9Tb1g0TUJPMXRwTmVQUjRrMkVV?=
 =?utf-8?B?NmQrdGRiR0t3RmlYa2ltR2ZPTkdPTlNPeENkallxeXNUb0J5QnYxd1VqNWZP?=
 =?utf-8?B?bFNYUEJ1T3ROeGJBWjNFRm1NTEtlVTVBVUVjZFE5Z0RxbGhlWHdqQnpHK095?=
 =?utf-8?B?SWZycG9WWHVKSG9IT3hocFAwTm1maS9qQ3dhZXYzb0ZzdjE0S2d6cE5WeW1q?=
 =?utf-8?B?dzNIOXl1aFV2TVFMeUhXRGZFQ3JYSWV5RTJySSt4TEg2WktIT3lHWFRYWkdn?=
 =?utf-8?B?YWlSWTFJd25NSW54dFVOeTJWbng1OXJpMFVBQlVkNitSWXM3YjRTbHdzRDZR?=
 =?utf-8?B?R2oyUGcwYk5DMDNlRHdTYmtJSVJLK0YrTWNSdDJEd25zZ055Y2lIMmh4dEZB?=
 =?utf-8?B?SUtSNE5vdHBIQ2tncHc5b1FpOWJVOU9RazRDNWRxNm9KRVVsM3lKdmhSb0F2?=
 =?utf-8?B?WkJucjl5SXJ2aUp6VUl0SzBnK1JBbzhwTXBMcTV6eDZRbVgySnZwc3dPUEZ0?=
 =?utf-8?B?bGFoMDBhQmlueHlwTllKNVdaMDQyZmZsU3l1V0pqdTNrZlcxYUg2L2FzU2E3?=
 =?utf-8?B?UUVVWFNsWklNbkRDbnpjVXUwc00vNWN5VStmNmc5OVFIdEVhQzlwejhwOEp6?=
 =?utf-8?B?d25MTlVZeEhkK0tYSFRNcXM3aFcrUHpHb2Y3NDhuZVdMQkpYckhMSjFvL3VB?=
 =?utf-8?B?QmRtUjQzaGE1Wkp3QmFZd0hYbXVRK3U1a002RXBrM0E1Q2pYME5NVzFJditY?=
 =?utf-8?B?WG9HZVBNT2xGanlKcmVjY3JyMG1FSkVmSXcxeUNRNjlmNEpVc05TMWExWld3?=
 =?utf-8?B?MWhxd2JTN2prUExCRlR2ZHJVTXQ0dUx0OXN5VTJNKzdBa0g0QWt0dz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: b1b3144f-6171-4406-9035-08df5096a932
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB6054.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:52.4916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nBtoNPxslT/RIfMlwFdYhmEnKlCXUEQcjrIEFrdTUanMlSUButm6eLQgpItu+7qH2kBvOLFO1cRK7ulr6IkioA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP265MB9031

On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
>=20
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
>=20
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>

Please ensure `#[inline]` is added as Sashiko points out.

Acked-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/helpers/rcu.c      |  5 +++++
>  rust/kernel/sync/rcu.rs | 35 +++++++++++++++++++++++++++++++++++
>  2 files changed, 40 insertions(+)

