Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796084957;
	b=3V5/7UJ1Pw3ZbS9HjeFwJiCsLrs/e8XOPafhkvEp+hDhImNUqvzmcHJ8s2n8Fz/As6a0
	 9TinYPmjFODpoZ9bB/wi/fuhmd/1PPykszx3stqJM+8KYg6KlbuiRHoSXMrLDohytQp1U
	 rWJ2Fwfc4DLY2BZb9bjc0+2OQwpvE4Euzct4yEIsVIpqGDPOLHBgXLyKr51j7mbxFHEiN
	 XXewECoIIMvT4AWC5csxL2/mpU91cd5rXatn2+XuYy7plZvGEYQ4evnayCUTZ7mBBSb0P
	 j0SXOAww93H/c0twpP3PzWnymYf1lAxrQI5YXxqPgU1LyeZb8pzxWPgX7AoNKarKwwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084957;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=s3/pk1XNr9jqax3Gi+8lXzOHJkb74egEpcaHHCZOzX8=;
	b=uRpAfr7CqgtEBE1Dtk0R9oK34nIC1It6E8Lu4P52tVgeH3fAIuTmRdj0dWM6GD+V+QrH
	 +jmWZUljsAaui1Bu1MQRhF93idVhyIwDOcd19HNVTIxW3K/0wXea4m2U07rYX+JVbdeUg
	 HaP/jxi2QuGEsEdC6Jt20SYvLGxIZDPUIB4xHJ/CEJ/WhD/+uAxOCj4oGuuJDz50IEYpL
	 0gxDwg4imKTBSGMnYkWgHxNmki6+LYxixNeFb1iOiYu7dbsXkTAcdf7arDrhioWKiQs2D
	 4V5BbeLO2Z87szPo6s4ku5+utgzynroRuMR9k8KIymD/r/E4HVbOcxtTgOkSAAqVSVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=O26gGs2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.83
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023083.outbound.protection.outlook.com [40.93.201.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DF5606A31A;
	Tue,  1 Dec 2026 00:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=O26gGs2S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FDb2rAo8bvHG03NT3RjMaTlWns2WdA85tHNuvbpGiDgsbNTTMB9M+QiTss93wAt8KY6ZVChV+rMRwC1gqT1Iqj6eSPJEkuGUBdKDYaSQUTVIXtpGjHL4/oR/CjIRWJEqUrpsPI/7zSARW90rP2GPiluPb4Pn8KwKU1p4sOOG+cBSmVoLTy0j5ICh2n53R6rBSnZrAT/a3PAqGDCP67Uyc2VIhG1RqchWgYykOvNJGwjlmcRONxGpQmX+hKmSitU7tUKU8B7OoeWY7dK4dXTDWlFM7hzskVknW30Asa4N0RZ+aNuUGhU18wXhmahpR9vXMe2xNRoRULHRiGetaz9Eng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=s3/pk1XNr9jqax3Gi+8lXzOHJkb74egEpcaHHCZOzX8=;
 b=U6MPivgrfNFSxYUo6XdpFYsAYptQ3rrNXKXQjJZf2ewGmBZ29afzY048DHRFKSkQqCcD/jhTCaSru4Rp8oQkYNLqlc/PIQ62qo3WP+T7oT+z/VMBNILSIXjm+6nt+c4gHiGNRUBDDtH8Krj7od0mO//NxxPmN+qyG/OPZJrULvUjNHGHA+KAbJVAww490rgY/2ssf9EfD06MvTdVkRPXQv7uplJ9KMR7+eDbi7DKpYLiQbrfLjoVh4rt53B9mGLaovktwX9VLxjmaR5Wgkxsqg8xZElUGK98HUL5oDO3OaBBZywJzDpUjHoXfKQfauVYK9ySXL8e0vrBGF57CebZnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s3/pk1XNr9jqax3Gi+8lXzOHJkb74egEpcaHHCZOzX8=;
 b=O26gGs2SBaFaXV1InWC/uiTau0VLNlQFouzNHfof7BF7+72fFZ1KPU197ce3aO7ZVqZ5jm7rwJbdfEZuttuafc5N+GrnVMzSpfKu4JYydeNLQ7wmiybuV/S3GrpbMNF5wYZZ59AJ5zpIarZ/hWk39fgDvRVsvC21zaOEv2ZMK2U=
Received: from DM6PR05MB4137.namprd05.prod.outlook.com (2603:10b6:5:81::28) by
 CO1PR05MB7960.namprd05.prod.outlook.com (2603:10b6:303:d4::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.12; Tue, 1 Dec 2026 00:29:12 +0000
Received: from DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b]) by DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 00:29:12 +0000
From: "Ravindran, Binoy" <binoy@vt.edu>
To: "paulmck@kernel.org" <paulmck@kernel.org>
CC: Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay
	<neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau
 Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan
	<jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Josh Poimboeuf
	<jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek
	<pmladek@suse.com>, Joe Lawrence <joe.lawrence@redhat.com>, Song Liu
	<song@kernel.org>, Ingo Molnar <mingo@kernel.org>, Jiri Kosina
	<jikos@kernel.org>, "rcu@vger.kernel.org" <rcu@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"live-patching@vger.kernel.org" <live-patching@vger.kernel.org>, Yafang Shao
	<laoar.shao@gmail.com>, "Shastri, Jaidev" <jaidevshastri@vt.edu>
Subject: Re: [PATCH v4 1/3] rcu-tasks: Add helpers to visit tasks on the exit
 lists
Thread-Topic: [PATCH v4 1/3] rcu-tasks: Add helpers to visit tasks on the exit
 lists
Thread-Index: AQHdfcUQnIWlHKLdE0+Y6XoN8dKWBLdG6O8AgAAHtTaAAB1WgIAARtsv
Date: Tue, 1 Dec 2026 00:29:12 +0000
Message-ID:
 <DM6PR05MB4137F26038663BCAF976D0A0D14D2@DM6PR05MB4137.namprd05.prod.outlook.com>
References: <20261126-klp-series-v3-v4-0-2ad73e9c9254@vt.edu>
 <20261126-klp-series-v3-v4-1-2ad73e9c9254@vt.edu>
 <9c5f9c77-95f9-4850-9355-13e9ac0ba6d4@paulmck-laptop>
 <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
In-Reply-To: <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR05MB4137:EE_|CO1PR05MB7960:EE_
x-ms-office365-filtering-correlation-id: 511e1ece-c147-441c-c18a-08df4f421f97
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|786006|23010399003|1800799024|10070799003|6133799003|22082099003|18002099003|5023799004|56012099006|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|4143699003|261022075727099003|261009223027099003|261026140227099003|261021121427099003|38070700021|11063799006|10067099003;
x-microsoft-antispam-message-info:
 u2PLJu0xcdk8pNj0NugZZVpZ7WBU5oTo7dvE6Dg0ssnWJv1ssTkmj6QbeHs4QLt05FnhdQ/amfui8UmSDb6RlAM6AUa6BrFcPXXG3by2vTjCUqzImmfYUxUSXNJPmC1KLgK5nsuWOlfsL3D7eAZslSf3cZ026nvkIp2Dm9LPX0DvWlhiO45/8HEFcnO8U+EokWSb5SrpapOuTcaZaHIjdiQiOWP+D0JFrDlsNOFqGEFfoLtb8nn7QbEIKJoGTPNSfeQFaln/v0RtGVK9aE7TUjOr2jCc2jE7gLv+d86R+cQh5RB6UytxUskEE1qE2Nul5SYGj7/OAKThYggWea7Jw1o3sa4MsFNGFQcCAapZbItT2pavAdpgQ8D75iqjsnoqydLe3ibZEXw0mfj4OhKillNdyq6LGfJSEQr+WQOwBuHAaOb3HLzLfBxpb91i5hDsfHLTNrIZMpblZyMJYNk7DCHgquPt+5VWqDaAwl5OdNpmFhQ9NAms959JQOsLm7NQlJrfE4cDpLDi0pv2y2SNR3ccNQHn2iDaAgNEBPj1i0HlHGZWRc317ZTZEqmlYujFJvjatPnmcDM9IaFdKtx8ShvfgDP6Q5BTAhKeyn6TUq/jFVORbXs8XGhSpETtQPqd4bO6lA3Klv37xVJ4IlHhELrKDeUM71hZI0ml/JYgZ1+Ibh2gFAv6545Y6Nw7F49fT2kzwh9Pn8QZS4n/4bfgQz+GxoTHyXZT4WRo71MOwfI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR05MB4137.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(786006)(23010399003)(1800799024)(10070799003)(6133799003)(22082099003)(18002099003)(5023799004)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(4143699003)(261022075727099003)(261009223027099003)(261026140227099003)(261021121427099003)(38070700021)(11063799006)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?V2XMY6lRWEmev9OkVOV0fKF67gHlbBy5uwaU2GppNilmQAHZ+l7eYAHyNY?=
 =?iso-8859-1?Q?VY97/HgKSBDUQ8PmZpupvLtJCFMQHpQrc8yiN22SvoS6FUud/JGHTfvTtu?=
 =?iso-8859-1?Q?ggIVe6nXtVJ15cY0W9h30EM64dnKw3n4wqTVVEVXzDe3A4UtjnX5Ics++N?=
 =?iso-8859-1?Q?Mz9Gm76iI4c8ykXsqQf/NmPx+1wxtcLkH/UWoYiRmEtwHneLPVvsyeUDkq?=
 =?iso-8859-1?Q?zEUCr0MdVCI0IGjNrs1mNJNL9+Ts21kO3ZufSvXCulM2Npg9qUypbpawpF?=
 =?iso-8859-1?Q?tZixlWUC3GBu+Arm1mwKB6+zz2cTqoy8tsnVwOYHpKS2cMJbked/fCGXq3?=
 =?iso-8859-1?Q?t+jSpPjY1BlFYLgwMYI9x6+Wiegi/j2LKcSGnluoo4hfjctF9/TpVQVNRR?=
 =?iso-8859-1?Q?21++HuQZ3IGDoev5e1afJOA2Ocp3aKh6Pz2YDnmfhdw+kch83LJHqLqluh?=
 =?iso-8859-1?Q?76Lp849G666MaPFastzwoxY9DKWoWhYPBHNdDYzdp4MYfUNlFQc1cow0VZ?=
 =?iso-8859-1?Q?9zxRM4poRK5/QUJi9itW97xgIXUGbWDPbMcGFfZhepFg+Rb7pbmvTE83BF?=
 =?iso-8859-1?Q?cQa9dWtQAdWko88JdtB/6qLlmNmPTnX4XNOWW6SetiRD4XSi7Vn6N5FASU?=
 =?iso-8859-1?Q?8wTHjCtkIv+ognENv1sttXCPD7tTFynmT9W25OFxvGqqplLyo+0UIYNtR7?=
 =?iso-8859-1?Q?MWqcnc5Si30Z8gNnDd+6gBsUK0U52G+ENgqmimcbFsiQOUJlLf/M2KKnLg?=
 =?iso-8859-1?Q?BxRanb9LTD0lSJmDDZJmCafqtVM4djCuhWWe1b/koJO12TkSYKyOQDIbie?=
 =?iso-8859-1?Q?otCwOrkPqPjV3oMCfRPfrlbWpWpb0ZlU70ZL+G+t5Q0hD8D8ZC9M9QvMfI?=
 =?iso-8859-1?Q?Wua9lh8xZRHzUlGwBqjB5uHPeeqkkRXfvVnRkhb1nKZgAbIJAdsRsf8d/g?=
 =?iso-8859-1?Q?lqOD8KL+/eLvpuECZ2E5zn1ppdneoOwqf+fusn9gFPsccjUVIuCiXQahyP?=
 =?iso-8859-1?Q?1Zs7EAsNtWv/r30aGBBFAMxMW1pTbCJxRGMJBtNA6S5yXXDrSANqmCPHpZ?=
 =?iso-8859-1?Q?bOD7ZXgmo2ilSvSZf7F4EsUwU5zrfBPVRfNBPujLZP1EZA5tn4YK5X0Vk9?=
 =?iso-8859-1?Q?QWk0y+CO0jGA4NK+l0k3gavv9ZAzFTFCTdVYe7wzdLVscXZRSdxtrk/8+2?=
 =?iso-8859-1?Q?UgRsPl8AiU73YqgYPM0Vx2iWenNdQuesXxCb1J/AtsMeiBwIoWA5lnZN6p?=
 =?iso-8859-1?Q?n6Kbg1Mdi7Wo5OueGW4Y/vZrsIo8PVsIJQ88X/HPoi43159YgqDf6/rCdF?=
 =?iso-8859-1?Q?3I3uciFShnKErOMARXbTz79D2OrKpCbXSsrn+suFocU0jnm5Vxnbhfm9h7?=
 =?iso-8859-1?Q?O0HZ8cjZZTFNF7E0jIywF8Qz035eoDHWljZMAQcPta+CGG3Y2h6meec+Z/?=
 =?iso-8859-1?Q?KA3Ghz9yx8p9j5plyMe2GI8Ze2UKVFBp9T7LHbu9ab620Enfos7+L41rmV?=
 =?iso-8859-1?Q?ACoP1UFL64FiZOljW+ykCLvU2QSh6dLoXGoqegQIDk/3KKZ8E/FzukTgTL?=
 =?iso-8859-1?Q?gn2E/B+Trtq+uw9yJasP0qq6ioI8TBxe5DkgShU5Ze6O9d0Y2Gp8rRLjY5?=
 =?iso-8859-1?Q?tp8zwFfligXFBfSQjeURjSEH7gTZKupgyRTphnP67gVN0TkVSIYM1cwkdQ?=
 =?iso-8859-1?Q?Ha+3Llv/U6CxgnRKFVAQ3kbp6lsW+molH8+Wm8WeHL/KnxkL2dcot9Lxuu?=
 =?iso-8859-1?Q?nCj2OJD5G26GQKMwx7G7koNw7zHazNcua6VE3qEwl3S2B9?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR05MB4137.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 511e1ece-c147-441c-c18a-08df4f421f97
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 00:29:12.6020
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 17NSLDTkH/iZXEypGhUhrn9CFMWyJ46MTCI8UmAaRTzjBht00tSgFPNO8HTvYp7j
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR05MB7960

=0A=
On Mon, Nov 30, 2026, Paul E. McKenney wrote:=0A=
> I instead suggest keeping your overall algorithm, including your walk=0A=
> of the tasks list, and replacing the call to your Tasks-RCU helper=0A=
> function with synchronize_rcu_tasks().  This does not wait for tasks=0A=
> with preemption disabled that are working towards their last call=0A=
> to schedule(), but those can be handled with a subsequent call to=0A=
> synchronize_rcu_tasks_rude().=0A=
=0A=
Thanks, and sorry for misreading your first question. I see what you=0A=
mean now, and I tried the core of it.=0A=
=0A=
The test kernel is v7.4-rc2 with that change and nothing else from our=0A=
series. The transition walks the task list as before, and it does not=0A=
walk the exit lists. Once every task it finds has switched,=0A=
klp_try_complete_transition() calls synchronize_rcu_tasks() and then=0A=
synchronize_rcu_tasks_rude(), just before the cleanup.=0A=
=0A=
To trigger the race, a test-only hook makes exiting tasks sleep after=0A=
exit_notify(). Two livepatches that both replace do_exit() replace=0A=
each other in a loop, and the old module is removed each time.=0A=
=0A=
With a 2 s sleep, all 12 runs crashed. In every run, an exiting task=0A=
woke up and went back into memory that the removed module had used.=0A=
That memory was unmapped, filled with int3 after the free, or already=0A=
holding the next module's code.=0A=
=0A=
With a 20 ms sleep, all 12 runs finished their cycles, 120 in all,=0A=
without a fault. Without the two waits, the same 20 ms test crashed in=0A=
11 of 12 runs.=0A=
=0A=
So the waits only delay the cleanup. A short sleep can end in time,=0A=
but a long one does not. The reason is that a task asleep in do_exit()=0A=
after exit_notify() is in an RCU Tasks quiescent state, so the grace=0A=
period does not wait for it. The rude flavor does not help either,=0A=
because it does not cover a sleeping task.=0A=
=0A=
That is why the series has the transition find these tasks on the=0A=
exit lists and check their stacks, as it does for every other task.=0A=
=0A=
Thanks,=0A=
Binoy=0A=
=0A=
=0A=
