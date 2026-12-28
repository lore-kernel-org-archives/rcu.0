Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472531;
	b=qC1glMiPxTg/VQOFU/p8UkVSZRXWXT64BH4yui95Lop8/bwLMNVMYMDw/NMNzMThts4E
	 1fYICqHGYqEEivzxAT0RYZI7fzVBVdVJZ04XsqprJ/pkIEkrqRwpPlWMjiHXuc4sB09K/
	 /dOG8LPNvrxnYN4ySs2oEqWJIVBxwJcmGou9nPFgOH8ZNOiiRZInkixl/f5HnDuIGxoIs
	 3BPn9Dahe7sUsFj3CmMeM0Q3578GAHhkzPo0nuWMpAcL6VypWDuvc0zLH4VcNCRZANyV9
	 6ikIpSDsoJaSn+e8wRffjQMAydN+5jMumy3D/qjQgx8TqxLphOZmmZw+zMrmngW9tgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=KUcAJJk/XwyeevkNe+ZtJ1RIO2Zg59pCD10aZCY4AXQ=;
	b=ufqhs7Vta0kf4+p32smxFl/4PMV6kqMrBqPuLVBXR2p9XAoHXXEkNWfDRBlc1eAUd9NN
	 KXpytAukbmaM4DXRQrnT7nRU6+z7K4tZrV7Lvf+rC88wsfc9VQFCWQ3CFLVC+yChu7hke
	 yKdsIJIsSODC6BgehO+h4W0V5qLMQgfk7ATqyXf4Q27DbllHcKrZHdIXCoHaLiHdXFmtB
	 2pzw5jA4dZAgcT8IWn8SUWsPzfL+3m1KratnqLNEAXOoGUkPh09yIcn06opSG/uOiqnjt
	 MODs2569dMnQKrHZdstClv+bJ3eFCWbIDmKOemdwrHlyA6o5LpGN6Fc9SaVKqKccxSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AXxE9xwr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.137
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020137.outbound.protection.outlook.com [52.101.189.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C72606A31F;
	Mon, 28 Dec 2026 15:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=AXxE9xwr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ktFZ7HK50LoyaUncjuyoabl+hBJ+yUjNzBQKWDuF3tls98iMkA34hl3WZJPwRfzOgs2SWuMdXJP4cKWmPt/qOmoBR48U39jIAHCWXRWJp7m68Z1ND7e+7WGPHlLo4wO1dkLF3LqN/7cOAbq5Utw4ZnhIwQJg0ObiYfcLZftBc/iXTQkgCFL+be4PAlyPLV6ntyAAHw0gPgo5zXRN03CROP6cda4htwXn9WnQ31dIYgKhm+BBRIzFvjlSkrAdmt7rhdJCScDHOfjgmsW2wJeebAGwi8nrthUpHDFzQDEbria6VxXFBQUMshQSLnoLi1G6dbzzsK/UGPbDguhO8Vm46w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KUcAJJk/XwyeevkNe+ZtJ1RIO2Zg59pCD10aZCY4AXQ=;
 b=JUrIwgNeBAGUC6Ka02ybbHJdahIsyMCbNmg1wL1/MvAM8suHYBA528ZZx88fJYqMfNf7/tfskKdt9G6TewWmkE1g/tBTYh90Gmc87T6bLVzishrFB+FnmG/UVx5UFFsAcM9xd/ClNWy5L6CgT6CK6VesXMGevtWR/tXkvUpD/fyxzeIdVxnvj10g+XBhD/YtUvLF2qWZeoq09mDRAkZT0ngbKKwGGi9UexGJdL+K4jN6hlHZbbCXjl0AMyJXLehlRRNAgOB1lR6v+d2tAjfOB4Qguvf7qZ5N4Xnh8+hi70KQO09/q9yAjLJicbowy81ISlPy8CiDeyyNKw6g0LNk1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KUcAJJk/XwyeevkNe+ZtJ1RIO2Zg59pCD10aZCY4AXQ=;
 b=AXxE9xwrLsLObpVSMAXNFeLTCgWQe5kxjfxLZ1GJaD5DDzEW+hk4auFC+LF/11ijuYdHp5W8U4Q5D9qidcp/0hhpn1MrJ9hD6kpBbYE8oDN+aXISy4m2+rubZ7ffLCRJWEAlpR8NGI0JxvxjaWLWcJ8dU8656X57bHVpUOwhG8ogh+1VSrPuMvhbybYygsC0AUCBvRnFhIlnlVL7gaWBhJQFriAar/nzPXd7iXzDxyISbwWFcYZDl4xaTxEKYsr7Xi9272iOLU4AyRcCjabNAdf8Miw9MAeBkePZkE8PZFmWWMzGx4ZgZYXy7h2iJK5PE/y+qOmxIpCB2WGNAg0Nyw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR0101MB8191.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:52::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 15:42:06 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 15:42:06 +0000
Message-ID: <adf33a26-aeef-41c5-a76c-a911df42cb4d@efficios.com>
Date: Mon, 28 Dec 2026 10:42:03 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores after
 rcu_assign_pointer()
To: Alan Stern <stern@rowland.harvard.edu>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
 David Howells <dhowells@redhat.com>, Jade Alglave <j.alglave@ucl.ac.uk>,
 Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>,
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
 linux-arch@vger.kernel.org, Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Lai Jiangshan
 <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 netdev@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Christian Brauner <brauner@kernel.org>, Akira Yokosawa <akiyks@gmail.com>,
 Daniel Lustig <dlustig@nvidia.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
 <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0299.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6d::19) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR0101MB8191:EE_
X-MS-Office365-Filtering-Correlation-Id: 42f0f0e5-64bf-4715-7f2c-08df64f92060
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|261223233116899003|22082099003|18002099003|10067099003|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009221227099003|261009223027099003|6133799003|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	HLQmhWUfkS9y4ADF4FBYprda4uyuGVU250XEWQ8DbE5mLJjBGrmmYKxgagpEG/Bm6dG9BHmmWDQkkSoa2O0NNFc0D4vt6Tz3sorDa67RxWFiouaxx6Z/W8d92516dJRk7jCSmvih73LWkXZfj7vn2ADQ1lflzzfaWuv+aQG5/Y/HF+zmietWybKRvUzhM3SBOw0bF+0+svBJpxaZoDt/cWGHEt4CQfll8F16kR2YB/A4YG9D/lrE1xKWO4KzgWdBgybVg9rvuQ1Lxeup+fzhBKddAlY3OGHGqPw5kHxC2MGchz1zR9NOoqdiISnuiSnDAaaDpj9WvDreLdHTB0cPKVV7YbxZL2qwUa+wW5pNwnxCjRlD2kdK/HaB82bqs1+UkwOOucCRS9wCoBdDU5TTOyRhyZoYxVXsTpKour39GHt5vGxZVRPoIZSIQ54xS2pENTq356iuXlrBW0k+7BXZ8nuu0xHVMknrcBtG2eJOYRoHcffX/Er5BBiz23V4ZHimk5+4TtYpkJQWcdnlZnV/rAD7OWT5Hnc444eHGMERbMV4esAOG6BaCCXzugURFd6sTR6duks63UIoTCdTCYd9Ca1veXWcLv8nqGTKuZMaS+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009221227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V3ZTTzBHaXl5SDdocHQvZlNEUjJUSVZNcXVwWnBVV2lKUnJTUm1UeTJDSy9p?=
 =?utf-8?B?SGg1UHpxd0FoQjF5SEpGaHBsTkE3RW9xM3VhVFMrMWE4Qnl6ZFBVNFhBMHpG?=
 =?utf-8?B?Y1U4UWZzMlRDNHZyWlZJRjdobDlaR2l5b2w3NlVvOE01ejNZemJ0ZVh1NDlW?=
 =?utf-8?B?WEd0ODgvYk51UDA5QkpnOGxzTGZjY1RWakpFaVN0OTdvK0NDUXFHcmJtU3I4?=
 =?utf-8?B?Z2dnNkduQVVuUnJDclg0ZC9IangvL1pWcUhRT0tkaENYWlluejBDN0VkTVhV?=
 =?utf-8?B?bkhtdVdjZW9QR2tZTCtGQTMvcnpsMHBLb2ZmeXI5Ukp3WDAyMThoNHd6R3Jj?=
 =?utf-8?B?eWxIRzdkRnZzajFlNm9DdEFLa3VuMHBhNUhWV2NWU250TlVCdnJ2dnlTTi9L?=
 =?utf-8?B?NjdzUVJNWFA5aWhncm4xWXZSUGZ0d2IxU1pHUml0UWJvZ1FEUjI0ckJYNkZx?=
 =?utf-8?B?UjNRdUd6eEFjbXFyaWhscVFhUGo4Ym9GbXpRbW5vTlpRdDVRTC9leHRTZHUz?=
 =?utf-8?B?d0tWY3FwdFV3NkJXaHViVmQwcDhQSGxxRGVLY2phSkdHbWoxc3l4b2FkMnNx?=
 =?utf-8?B?TzdNZHFTWEk5TmJ5bVJpc1A5TEF4OWd6UVVWT1YzRjdxZGJ5L1N4RFh3Zitk?=
 =?utf-8?B?MHg5THJGeWEwWHZQc0pEWGpMMm1zZmhEMUhPdkd2WnJYMUZRU0owOVVLT1d2?=
 =?utf-8?B?VzN6U3BDaXYzODJpSWVFSzdobEYwSG5hKzltMExyU1hYZ0ZlUzBnbGxDYkVh?=
 =?utf-8?B?VE10L2U2WXdWL2NjVWR3TmI3K05DVzQ0aWhNMmZwc3FOUGV5MXlsdUZZTm1U?=
 =?utf-8?B?Q29tRzdpZmJhVHMvL1pNdVE5dFBMMDZxc2Rza2huS3FleHN5Y29mQjUzNFVy?=
 =?utf-8?B?YUtGMTl2dzVWS1RNS2RCRkh4T3NCK2o2K1pycmptc2p2cXFJRFgvNlZFVmkx?=
 =?utf-8?B?Z2NDdTd5VjRWMVgrcUJFenJUSElxV0c0Q2lMWTlvRGxiR2x6aDE0Z1ZVbjRv?=
 =?utf-8?B?NmZPVXI2OGFIU05xQjh6ejcrbFd2WmU4M0pDaExmcmFSdjV3d3lPQ1Y3WmVQ?=
 =?utf-8?B?M0g3YnRoTXJYelBmNU91S0F6UmNwdXpKOHBGY1dyQ2c0YzVxdVU2RjFEaEFj?=
 =?utf-8?B?ZzY2a1BRcVBzMHpaMmJ6N2s2STFLRmFKTTZOTk9qQXo1QXBHZnE0T3ExcjZW?=
 =?utf-8?B?WlVFcm9UbmFxZitKNThSRFhFOG52cUl5aFRJUDdCT0NjRFVQY2MvZ1d3TEcw?=
 =?utf-8?B?eXBqYmdqQ25qM0RhdFRkaFl4TGxLWlRMb3c0NDhKUTVhS1Q0eU1VdVBzemhO?=
 =?utf-8?B?alpwdWRCd0dqd25JWDVLdE9oRk1lSFpuc2dYTmtaby9mN2FNUDZFdlpIYXB5?=
 =?utf-8?B?L1pPdW5tWkdvSGRQTytybkpmSWIwMnJRd3NySGZ1SW8yMVB0NUtsYlFuREM2?=
 =?utf-8?B?eXlJSHloWWo4L3NwellqOXl4MjUzYVluUWhnMXBzOTVzREVNc1dMdUhEOUhG?=
 =?utf-8?B?ZkVXdUJGbmt6UWFVZk8rQmM4NEE4Q3cyU2hvUStDbG5MQ2xNdXdML2ZDdTVJ?=
 =?utf-8?B?LzhMYnZwMXFXV3doM0ZjUTI1R2tpVU12VFk5UTVqbjN1VHc3dlFJUW0rRUJ1?=
 =?utf-8?B?em96aCs1a0c2eU1WVXFJVVRNZ2poTklMRzhMUnlKdndjRzB2d3QxaGMvMUxt?=
 =?utf-8?B?SVQ3cWxValZtaktjYzkrWHNNR3FLOTZqLy9DQU90OFk0eStWT0ZvWjlnTjE1?=
 =?utf-8?B?Y2diNVpjVTZtT1FsRG9mVjlhdUJVTk9sak0rZ3RjUXNEd04rdkVPckFkNDdU?=
 =?utf-8?B?dkVjOWoyL0V1MXlmYjN3Q2h5TXpCWnpreDV6djV2cWhBZTBlU0ZDTXJyV1Er?=
 =?utf-8?B?SStobnk1dUc1ODI4Z1RjeWJoc0hlQmdkd1A5NWRtYzhkSHE5b0hONzFWLzhI?=
 =?utf-8?B?eUZONXQ5Ri9SNms2d2ZaS01hcFg5U3ovOWtpZTlmKzF1WXU0UUJLMStPQ2Yy?=
 =?utf-8?B?NkdjS3ZHejkreWdjQis0V1lqWjNaaWI3a1QxWTVlYmYzNGs3WndydHFhVW9r?=
 =?utf-8?B?dzV0azkyS1FZQm5uaitvNU04cVZYR2Zha0xNNGdQc0NKSitUSWx5dlpaVWEx?=
 =?utf-8?B?UmVMSnpjRFVHRlpEZkJyTzNNNHF0WWpJOHJJU0ZPSXZaYXRWWHhRS1M0dnBr?=
 =?utf-8?B?QU9paHptb01JN3NtL1dPYTRtTVNEdng4cXo2L2FYckZqYW9jSjl4QmtTTjNx?=
 =?utf-8?B?NzNmTlY4TGowQzlMV1RHNCtQMGlhUEF0UHcrTzhtaVNsVnkvaGdPRU1uOTFG?=
 =?utf-8?B?eGRzamlPejZwc2JpSXplb3ptNzhvMnZuZ3JSZFFPWnBPRU5jd1YxOGpIa0VN?=
 =?utf-8?Q?oBfbA8MEiLEzLuCM=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42f0f0e5-64bf-4715-7f2c-08df64f92060
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 15:42:06.4104
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6XtI/MyBV8k9Nw9Hidde2HNS80HgjyUly3xcVW7FPtKs3Vlr15JMUkwZBgZQ56HHcAqB8wokINQadBusuqGiwJwIw96OaR97r4OD0HGuCvE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR0101MB8191

On 2026-12-27, Alan Stern wrote:
> For example, suppose you have an RCU-protected list containing A, B, C,
> D, and E, and you do:
>
> 	list_del_rcu(D);
> 	list_del_rcu(B);
>
> Naively, it would be logical to assume that a reader traversing the list
> could encounter A, B, C, E but would never encounter A, C, D, E.  But
> the unordered stores used by list_del_rcu() do not guarantee this.

Right. I checked it with herd7 and the LKMM. A reader can see A, C, D, E
when both deletions are done under the same hold of the list spinlock. It
cannot when list_del_rcu() uses a store-release.

This problem is older than the one which the RFC fixes. list_del_rcu()
already used a plain store when rcu_assign_pointer() had a write barrier.
So it should have had a write barrier too. It also affects more
architectures: all those which reorder stores, not only arm64 and parisc.

> Maybe a better solution would be just to use store-releases in
> list_del_rcu() and related routines.  What do you think?

I agree that store-releases are the better end result. They fix both
problems for the RCU lists, and rcu_assign_pointer() does not need the new
barrier.

I first noticed the initialization problem in liburcu. I fixed it there with
a store-release in cds_list_del_rcu() [1], because ThreadSanitizer can then
follow the happens-before chains.

For the stable kernels, I would still start with the barrier of the RFC. The
reasons are at the end of this mail.

I wrote the store-release alternative on top of v7.4, without the RFC, to
see how large it is. It is not ready to post: it was only compiled, not
booted. These are its patches:

 1. rculist: Order list_del_rcu() after the earlier updates          (*)
 2. rculist: Order hlist_del_rcu() after the earlier updates         (*)
 3. rculist_bl: Order hlist_bl_del_rcu() after the earlier updates
 4. net: Use hlist_del_init_rcu() in sk_del_node_init_rcu()
 5. rculist: Add list_bidir_add_rcu()                                (*)
 6. nstree: Add nodes with list_bidir_add_rcu()                      (*)
 7. rbtree: Order the initialization of a node before later rotations (*)
 8. rcu: Document that rcu_assign_pointer() does not order later stores
 9. Documentation/litmus-tests: Add tests for updates of an RCU list
10. xarray: Publish the entry which moves to the head                (*)
11. net/tcp: Publish a new TCP-AO key in current_key and rnext_key   (*)
12. net: bridge: Publish a new VLAN as PVID with rcu_assign_pointer() (*)
13. lockdep: Publish a new class in class_cache with a store-release (*)

(*) On arm64 and parisc, a reader could see an object before its
    initialization.

Patches 1 and 2 fix this and the order of the removals. Patch 3 is mostly
about the order of the removals. Patch 4 is for future callers: no current
caller is affected. Patches 8 and 9 are documentation and tests. All these
problems were found by reading the code.

I looked for the places to change with scripts and by reading. This can miss
some of them. I also found about 30 open-coded removals without a
store-release, mostly in net/. I left them as they are: I found no reader
which depends on the order of these removals.

To compare the size of the two approaches, here is the code which each one
changes, without the documentation and the litmus tests. The alternative:

   include/linux/rbtree.h        |  5 ++
   include/linux/rculist.h       | 95 ++++++++++++++++++++++++++++++---
   include/linux/rculist_bl.h    | 16 +++++-
   include/linux/rculist_nulls.h | 18 ++++++-
   include/linux/rcupdate.h      | 19 ++++++-
   include/net/sock.h            | 13 ++++-
   kernel/locking/lockdep.c      |  8 ++-
   kernel/nstree.c               |  4 +-
   lib/rbtree.c                  |  4 ++
   lib/xarray.c                  |  2 +-
   net/bridge/br_vlan.c          |  2 +-
   net/ipv4/tcp_ao.c             |  8 ++-
   12 files changed, 173 insertions(+), 21 deletions(-)

And the RFC, with the new barrier in rcu_assign_pointer():

   arch/arm64/include/asm/barrier.h     |  3 +++
   arch/parisc/include/asm/barrier.h    |  6 +++++
   include/asm-generic/barrier.h        | 33 ++++++++++++++++++++++++++
   include/linux/rculist.h              | 13 +++++++---
   include/linux/rcupdate.h             | 10 +++++++-
   scripts/checkpatch.pl                |  1 +
   tools/memory-model/linux-kernel.bell |  1 +
   tools/memory-model/linux-kernel.cat  |  3 ++-
   tools/memory-model/linux-kernel.def  |  3 ++-
   9 files changed, 67 insertions(+), 6 deletions(-)

The run-time cost is also in different places. The RFC adds a barrier to
each rcu_assign_pointer(), on arm64 and parisc only. The alternative adds a
barrier to each removal from an RCU list, on architectures such as arm,
powerpc and riscv. On arm64 and parisc, it uses a store-release instruction
in place of the store. Patch 7 also adds an smp_wmb() to each insertion in
an rbtree with lockless readers. Neither approach adds an instruction on
x86.

What should go to the stable kernels? I see two ways:

A. Do it in three steps:
   1. Merge the RFC in master, and backport it to stable. The barrier in
      rcu_assign_pointer() fixes the initialization problem.
   2. Merge the alternative in master only. It fixes the order of the
      removals. It also fixes the initialization problem without the
      barrier.
   3. As a last step, remove the barrier from rcu_assign_pointer() in
      master. It is not needed any more after step 2.
B. Merge the alternative in master and backport it to stable, without the
   RFC. arm64 and parisc then do not get one more barrier in each
   rcu_assign_pointer().

I prefer A. The RFC is small. Its barrier also covers the places that I may
have missed, if they first publish the object with rcu_assign_pointer().
With B, there are more patches to backport, in several subsystems, and a
place that I may have missed would stay broken. A does not fix the order of
two removals in stable, but this is less urgent. The reader only sees a
stale entry, which is still valid memory. This problem was always there.

Does this sound right to you?

Thanks,

Mathieu

[1] liburcu commit d6705a2af367 ("Fix: rculist: cds_list_del_rcu() can
    expose an uninitialized element")

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
