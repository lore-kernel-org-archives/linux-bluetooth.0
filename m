Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=18.96.32.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403831;
	b=3dmDjwsbII5HC0O1wzZqNsxQRblRik+LPSPDp00Lg0oWD02pLRFyMJKrPiMaCEdq4C+T
	 upzRknj+W4WzYWTIEwTkM5CxNpQR628iEaQ7Mh3LKPDFoiKu+PqjgxavzR0HXG1rMmxVF
	 +FSjtZ3d8PQdMVNrIZlZbGGZIvAHjlnJeDcT4HVoI6vKbY6c3Glykh/FQ3ArrDEj68zSO
	 spMSDNTARBHnAQyAyf+ZyybGhIEDrS8IlKI/iSn/8cvIxDXzfc9e8PVaoUvT+EhnCXNNM
	 9/OWtFoLDurxQULoj5P3dVuIwPtMIrB+re11LoLsQG835rMSKtyWOAQ+vzClIE/pHzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403831;
	h=DMARC-Filter:Received:X-TM-MAIL-RECEIVED-TIME:X-TM-MAIL-UUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-TM-AS-ERS:
	 X-TMASE-Version:X-TMASE-Result:X-TMASE-MatchedRID:X-TMASE-XGENCLOUD:
	 X-TM-Deliver-Signature:X-TM-Addin-Auth:X-TM-Addin-ProductCode:
	 DKIM-Signature;
	bh=Yw+paWIlDaFzCkfFQPpwqbKE1aHz+dx++zQdHwFVgGU=;
	b=sLlldrI2FYyWYGcR5m8nXQzqAi+01Oqo761r5O69Mc6usgrWNRTVCuXpZVCDnoC+bVe1
	 +6MQXTiDJPHVHlWh7UUcs9xBXI820WQoHgpD19sdXPjepqsP9YaessJL5hDV+jciwrgvW
	 hOn3SGe7Bp2lB1tjXPw8t56UULuK0LeJTd87q/cHRRZRBPdcWvKvg28Mj89YJcWmFPZ0Q
	 qD5u+lpgslgwIBMmKQRBT2ysc7l8Sj/ADWnOoVNwWqWHs7SUT62MIiX1XG5n0t8erCv8g
	 yrTZD96c8Sx20k4xI2ySBC6lsUgD0i2z2pjbtTFm4r9qtiOYUaaN+8jePgeI7RVPRIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infosys.com;
	spf=pass smtp.mailfrom=infosys.com;
	dkim=pass header.d=infosys.com header.i=@infosys.com header.a=rsa-sha256 header.s=TM-DKIM-20211201111149 header.b=oPJVvyyP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=18.96.32.135
Received: from repostorp.tmes.trendmicro.eu (repostorp.tmes.trendmicro.eu [18.96.32.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9276B606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 06:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9276B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=infosys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infosys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infosys.com header.i=@infosys.com header.a=rsa-sha256 header.s=TM-DKIM-20211201111149 header.b=oPJVvyyP
Received: from 40.107.75.47_.trendmicro.com (unknown [172.21.187.179])
	by repostorp.tmes.trendmicro.eu (Postfix) with SMTP id 7B20BC0012CD
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 06:50:22 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1797403820.181000
X-TM-MAIL-UUID: 04745048-5d71-4ab2-82a7-78a2fd871bb0
Received: from OS8PR02CU002.outbound.protection.outlook.com (unknown [40.107.75.47])
	by repre01.tmes.trendmicro.eu (Trend Micro Email Security) with ESMTPS id 2C4E2C000428
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 06:50:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HPJZBcB1LKk9kJuaoaF2lk/s65ys627foel8XOt6+KCIsMgvgTZ6zWKS7JDH7Fst2EOJRSp9COW+0CX+FNvpmEuzZz0bnnjSVcYave7I2aXlOzCUI45DJzDFbWx32Sn+Fu+GqmHSCTZCwRxILlDeoA2WJ3ZegyO5htALf+vHdMEx20Q2dxtTvOZXfGkzRzBwuNuNf4T5ODMudnGb6doDxWZVy9UDfI12cHfm3iKJmfWmHSSFxlcrfoydS0+AscIMNJIWEo1vkpahXhaQ1mUkS85ebZ/PHINqJONbovAH3bTsQ7PSMA5BVTzZ0Va3azkgsuscf+KJBeEYKcpt5hPWDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yw+paWIlDaFzCkfFQPpwqbKE1aHz+dx++zQdHwFVgGU=;
 b=PLxTfTm5pBpyVmT1/IX9p16cQNV3iCJMmXxlhxLS372mnHfz5VZrUyItwf8mtYmgfgqK1K7xqdeh+p8A2qVQjROKVtxcisemLAUycZ0iwGUOLxmyNOkv5sdxodvQctYMUnmOIBHDxqjTfRldh1D1PT0C68+6Lxmjpchp9j48mPQ9JLn1UzQkCgh4nG4hEOTG/qvWVDPIvHRwd2mEqrE6WdOFWl+PmJESN/NX453HzSrKagP8ZUPap3xH94PvL9GTd+bnNGC4EzXkfFkS809HbzKYGr7Zk9SYbtIzxpnIJyTRQu3Nf4MEuzrCMN0ikWy0YH/qGiGOS8aajCfpH2H2Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infosys.com; dmarc=pass action=none header.from=infosys.com;
 dkim=pass header.d=infosys.com; arc=none
Received: from KUZPR02MB9137.apcprd02.prod.outlook.com (2603:1096:d10:61::15)
 by OSNPR02MB9874.apcprd02.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 06:50:16 +0000
Received: from KUZPR02MB9137.apcprd02.prod.outlook.com
 ([fe80::7504:60cf:8aba:3eed]) by KUZPR02MB9137.apcprd02.prod.outlook.com
 ([fe80::7504:60cf:8aba:3eed%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 06:50:16 +0000
From: Bharatesha Gouda M Patil <bharateshagouda.p@infosys.com>
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
CC: Ravishekhar Araganji <ravishekhar.a@infosys.com>, Sushil Shinde
	<sushil.shinde01@infosys.com>, Marco Casaroli <marco.2822863@infosys.com>
Subject: Information required  | Procedure for upstreaming BlueZ patches
Thread-Topic: Information required  | Procedure for upstreaming BlueZ patches
Thread-Index: Ad2NKaUDREQqfvetRY6UXQNFq9uu+Q==
Date: Wed, 16 Dec 2026 06:50:16 +0000
Message-ID:
 <KUZPR02MB91374B4657063979121BF256F75E2@KUZPR02MB9137.apcprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_ActionId=e305116b-e2c6-46f0-9f35-3f38c8d8c16f;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_ContentBits=0;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_Enabled=true;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_Method=Standard;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_Name=a0819fa7-4367-4500-ba88-dd630d977609;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_SetDate=2026-12-16T06:09:37Z;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_SiteId=63ce7d59-2f3e-42cd-a8cc-be764cff5eb6;MSIP_Label_a0819fa7-4367-4500-ba88-dd630d977609_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infosys.com;
x-ms-traffictypediagnostic: KUZPR02MB9137:EE_|OSNPR02MB9874:EE_
x-ms-publictraffictype: Email
client-request-id: ae4be7a9-223d-4f77-ad9f-8d9273756059
request-id: efbec132-03b5-4823-d6fb-08df5b40d7b2
x-ms-office365-filtering-correlation-id: efbec132-03b5-4823-d6fb-08df5b40d7b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|10067099003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 Iww/SnE5IyIlnF9tFIbxxv7d8ZfPLRQV07W1qLet6JrYojJ66nLAc8pwpbZX/j8vHq/E42n4C+l07A5NWzRZsCWZ9K9tSTVe0Cmn1br1rb31k8qy8do+mwUqY1b2BBW0LUjjVK3CFJj2gfCdpLEh9qPF8EPqXAu0a3x/LP+pbEFBlmPAnyKG7nKlF0JihY5ijpxvKj8PUqCiqXFJBte6AXvX9WrrjJy4oHIKvg/amMO04t6smS7rNDURNjFUYd94dp86wYjQ2O9QyOtTPb1iDFT4Z6i6WsfoyJU/DQMrDn4fdfk67yOxNdHxlf+Jf+thpm+W9MZC5AeeN1Oa1RBt6lIegUqcmjVxOgURpeiLuts7fPPBxxZegqQRAAAE05h59zlYJ2QuFinZPKUz5qTrY1stH2tCPbT9adcO3iA/J1GWkPWYRt87ItubWXTTUaX0D9NSofn/DlExibo+a+dq53+pjtpjYI7n2XowCwFox2BKVbE8QWHCvrfyCCZv1CmkXWNFlE77Y3S6YDn+PeFwBH2hp0VlxHhmfQDRji9ltzLGqrkDa/nZ7x3BfJjC996CLR/aBxDXbQc403GTRkoAgpxN88+0wnuInQVrbO5Lyihi97HUVcBtE7o5p6KtgKccqN7lGzXmQ7l13SEsfVfYz+8Xutxt/epdqSfQ8+cht62YvjAHtb+e7mT6bnG9YErWjqaE2nrmKv0rVlsSAqOWARJ5QCTgs4eKwH9mzt4umfY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?NK/XJPaOcqL07j5puUGEx6w0USko+uRbv8KmEWBY07RVaGyDMdAZ6OKQXh?=
 =?iso-8859-1?Q?ZmWIKmn1njulEUbdBhxCdIAOM7dNUgnUZecn+I8v1it1y+tmwpYtlKjQZZ?=
 =?iso-8859-1?Q?AkGBykRJspIocrtHRGiUcx2gvI2yrTEmUCJYvrmFSFfMR51U/rJet7nZ52?=
 =?iso-8859-1?Q?rRNVxYAFdVQ3MyrI9p2csy79gGR4rNi0WA+vjtk2VXi8EZ4eM2QnTrildD?=
 =?iso-8859-1?Q?EtOwt9h6DgNRR1RJsuud7TJ/qHFQAhoMHFRrJQ0m3Ebbhfam3CjSVJFq/K?=
 =?iso-8859-1?Q?3DEu3WVWVyVlNsugJPxT+LLPAZZdbevUYy3n2nrdYJoEIvWKrO+Y/xGsdW?=
 =?iso-8859-1?Q?0f1TIbB72SUvCDK/ihBEbg0kyAdn+awGlTWYeJZ67jLHqJLQklIvhqgrJp?=
 =?iso-8859-1?Q?o2NEkLyQqdQEStC+eBJVtFnoZ5li9rC5LeIPJzNb137W3rMIVH32YtaHly?=
 =?iso-8859-1?Q?QQNxlcYjF/70i4EzMnbvDMCP49e2M4VFsxIe954EDGmLc/1hNo9KxOV7mc?=
 =?iso-8859-1?Q?TVQ+uZVBlMikakcF+dl0ujFBIOhiZIulk7ep6UuAXcHEB2rcv501uSy96g?=
 =?iso-8859-1?Q?QrObV/vhy9NxihymLvoc6dJvy0q5+AyRg8tNwJ9mvJW/wsDu37ScJ1QoDY?=
 =?iso-8859-1?Q?6dwptVLwW5oPsr4BTIP8YUoiGuAC3tzPXYGxI/WtXtd2tkW3+XF1MakEzp?=
 =?iso-8859-1?Q?mzGh7TJAZEBL/yCyT/Y4bMdU5s00i/7hM/No23n5qlpPlfzeZRNj8x67K9?=
 =?iso-8859-1?Q?EG4lhB2FRaUIRKGvMSsDmb5kq61g70aLTHd2UC6+S/VW//nKFLDhIQGTKM?=
 =?iso-8859-1?Q?dq1Xff4RsQfuiP9u8SijJLNDabCWeheZmO0/iD/+w0u9kkTEhj0HGX8jt7?=
 =?iso-8859-1?Q?ieEGtoldnm0bOcaMiLUhkEKS8SYKyUS7kIxHimIhzvKc1Z+4ODd7U149b/?=
 =?iso-8859-1?Q?WPU7XFeZ/RKKbkwxejgHz/iQTlycbv35OAKPxGR1ZGA5wYw7WaJlAcsZg/?=
 =?iso-8859-1?Q?2wGbBwZ14wv+z8lLXqqiyEnDvPwMnlRmeYlpRzlTtYizYI6HxjDQZZD5qG?=
 =?iso-8859-1?Q?74YIw6YWm5Lgbkx2fsIEJrEAK0LSSzV9XX1r326EEaW8+D/zd0NrOclGQW?=
 =?iso-8859-1?Q?THBWaNTEri8UHKSmzu/LppaFf+i1ifFOlaSg3QYji/k6JGawul14Af+G4k?=
 =?iso-8859-1?Q?s83/b5BASos5T/aEjy5BCRnVRXPkoQd1p09Llar1u8wtNC2FAsnBDVc48R?=
 =?iso-8859-1?Q?mq/36+nUHr8s4E9uEBvTAzM/LsUUwmP+rbIjlO09oTmG+kMxszkL7TB/QY?=
 =?iso-8859-1?Q?+MgV5uvqAL6AmWloUueuykcdo6LsYM5d/Td7En0IQEFOX3bCNJcFUxqSX/?=
 =?iso-8859-1?Q?IQrxjf2aRiNS1bG+bqFDN7XfJFoH2nBKcEXGRBfKfY+xgzhXh6jp1dkPoc?=
 =?iso-8859-1?Q?Z7hkeeiAancofoyUtwuP0YnKAUEzAxkZ/WDpzW/y168YJb5lPYeINuwzTe?=
 =?iso-8859-1?Q?eqTsT8yz+RbkgKxWmpS4eERxTlt/8z13GldC9TX85EzKqJDMOkS5opdJ6q?=
 =?iso-8859-1?Q?nZWpGRRyQtMWd5xSRT+5X3kaijkcTKey1/LFx240BxK87ZCZUHxbfeEbYc?=
 =?iso-8859-1?Q?yinn2AfjwgQL4VzwMgKZaMt8tTGC1szOPjIOp+72716kXbEnZvLZbOrcDj?=
 =?iso-8859-1?Q?2VzZHGTCQx58FXw55KQcK0rzhH+zb2eZgbRojT21Kn5GAibnbf921XPUln?=
 =?iso-8859-1?Q?pJclXhcV2N1hy0Ld0SmMISEJ8dQJMMqSDcOI3hWbEyGl85mjgCfqjwCOHp?=
 =?iso-8859-1?Q?8tlD9sSNyHYkJ94y8HRvoAt9ddwxAU4=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	WNFqvCvseAadIkY1xh0qngk2gNMQ8b6r22W7doCJAMTnNntb4XqEKov3upV/QO5WNeIBDxv7C9rQkbOMi0K0BBLJjsoTMBhGj2YtWWWC3bm1Rpn4wrcX2l5+Hm9GIOb/ZsSOysJwuXYUZkkw6QsUuF1V9dpIErcJByIrYQQWnfPeWDFQ4z9ZabzTNxMjwyLLsnP2hqNNELv/AML2d0Xko40iyGbyXvSqmSSSt8ngiWUcDp1ELcDwcKzqfZasYCJnIZbLh6MDpyKDsWl3QoRB0KnvKWOVbProrP6dOvOKcqLl0REeegUS+gC59+MbIvF1xpBmk3NsMWlvdFxpRzUP/Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rLlyB0T+VncHZxZhyRIQkDNRle0Hnq9zApN0OdinHC+wmf+7ihTGWLDYSxfhwE5H/cZg33DKD995fY5/QtPrwkvmZSO4eSzIgeV1SdBQM/Ys0TKU932Z6IDvW8w18rH+d/GhRYnXrzcpK+MNWUG6wbfKYPSvTTk8c6MrbRzPfEDWiYUWHDtwqy1mr7a+q2u8rjPpJqu4A0algb6Rp24qYDDefclkBtzFJK6v7M3EsEzTPuRVlXgZSPHv8pchd/vxCmoUXl+ny9sMKk+/ujds5gReATlzwHDDdBXLBsf/lbtxBWVGWHox+4VHZ0tpvYSLOjPbQGPIIElNiBnS8eBZV6GXe81OSV41FcSKPaJ6l7nhM4cmsiutU/0SMz5UNCGkhDpkbolrPwXtxgmaUF3eCmIlp1/4MeVoJ+EMbs72e/XLqbmSUHqEBlkRlrb8tLG4+3wpknQlRZkros404eM3w0el9nNyxWEgsjOvRm0E1xD14r4DxoDt27Em+o/T3dIGQK1WNkUD24dGrcjixGG3whqnVsXUk41drcMlLfHoYeVGp/L4z74plGjBtD6vM/sI7rEw0b3cA5p3Had37RkNuEevScBLoK8VBEMjyoon4FCoZyVwMRDku7HkHzUJngxucco0FW8nF8Z/bAg7u9nFcg==
X-OriginatorOrg: infosys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUZPR02MB9137.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efbec132-03b5-4823-d6fb-08df5b40d7b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 06:50:16.4360
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 63ce7d59-2f3e-42cd-a8cc-be764cff5eb6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g3E/JpwTmIXiaxFIa/qyJbNiIuresQ9VG8PtszgWUUx8kn3b800zZg0Pk1niFI5zVl5l5sllvFPHgp3Q6dRgyctBwRTWkE3E1IqWLkIu5Lin46w0jPQt1Mio+Ap5I50R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR02MB9874
X-TM-AS-ERS: 40.107.75.47-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30384.005
X-TMASE-Result: 11-5.157800-4.000000
X-TMASE-MatchedRID: 1UfLpehmguvL6YH23zfNeALM3qrYpxJ7UjOqjUXzJBLIEVw/tNyThLe6
	urPFlSt5TJ17aQpsL26ry78l53FfCmVKzi1vZiANWZGRZNgbFX3mA0wyh8gcn99iFADiw3YLLOF
	6GwI/fMBEPsubv2Xp2wMgoddhlP6mbGcJe0i0FFe/svPi7485BkIp2pwQ814LxoZncY54rxYSTa
	fFaitw1C+ovuISK7Vo+nHHtNSnYvBpLDWxqH83caSYFFz3IpxkyfjF8MS6pxUKfRG6d6HFrK+eC
	SMeOiOkeREBrgX6VvWXd5qeMKfWc4J4BkjbDXMnWjsaYI4lh3WLADIP+HEIvHILZ6MiqpkfcbxJ
	XVvmvEHYblL+cPm9oLPJKCs8FiK+5/P2YS0bo/g=
X-TMASE-XGENCLOUD: 557c06d9-114a-46b6-accd-20d807d5d1c8-0-0-200-0
X-TM-Deliver-Signature: 921B1846FDAAD10314D1FDF2A9BF0832
X-TM-Addin-Auth: kCM3vYRs6Vp7f0gZ3JBgDvlqV9mlweZhGobxz32G5QAeJNNeuN1aWb+YOLb
	jy1cfydNpA+xy54T/CxEk8iZH7Aj5zrzz+abJCEwuKiKSIXVcmLlAlo6dddSEJfAKlv6QCqoGLf
	by2AzPr+oyvDGJ6unJOg9Ci5Jbdk8cqOI1R6b0EfpzOI37uLPdr7A8amookRyIexJLoAg5YOCtx
	VM/jZcYqHuH/Qxfsra1X6UMEWCJlZIZkcj2h1V+etU2Modnp1nIcy7fbvQPQyTAfATxxuO5O2Bt
	xP0znCbNJNgp+zPWaKARthv3CjVUJmTmmJL2fVcJa7diPwkpapzt49ps5A==.3PE84rkwS94MUy
	SNIyVBHqOITPvpEVCnN+FCoASEiP9gteFJPSpUT9ipgjCjM+kcMg6K5np09rIx3dI8TTxVLDWc5
	sdzGHQ24i7XOC1K/Gq1Y8NIt6/qB/0UXaZUIzUzIqq6EvrzcuB7mmw4jcWM/t+bYjOwT+3I/uYZ
	gtOh7vBeNaYZHsKEMhM2KjklbQVPRgn5eeZj7Orl8x4ls7ag9pdgU/N//YHhSA8v5PkeNoj6O4i
	ppIcQo5i9vnjXmOxh0f5Yz5bBzErpSBiXaGvC6l4pHILfeqA+a93XCZ/KPD7YRs0U8VR/9KUpDx
	TSkqzpWwhkmMjDKAvRtI1iVJTG/A==
X-TM-Addin-ProductCode: EMS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=infosys.com;
	s=TM-DKIM-20211201111149; t=1797403822;
	bh=IYpcvAVCzE2f6zpx1BLD7DGFi2h2SU9k4p3r1y6YjJ4=; l=1058;
	h=From:To:Date;
	b=oPJVvyyPCaOsolKVfxRFnxcToMz/E4g0ily8NdPe2cjj5A+RuZjSKoP+MRzQWQxlv
	 QjCmMgg+HbzWlVzAs1K6tDnehO3K5QLOhAD4kPfe2SU8Jknw7ADUMjb/awmW/J+0iS
	 uG5lQunRSQGUpRHa0ElCbxp+ZwaFblSEK8hggeMWgUAblXGkQaIh3DxnKkrfTRNwS8
	 VN0QQGW6+//LkkwN1VJa863k7mCCp/fvwaXcR3rdo+WqqLCfni7YDeFgOpDD0qy2qm
	 2Ua0vEEIMYdr3WUedQ2/hnWp+bHYmM1poChoNYXiAMP4nu1J8tsNfdwpXkXCF0uHr1
	 6BSi/il5Aub1A==

Hello BlueZ maintainers,

I am Bharatesha, working on Bluetooth integration and maintenance in the RD=
K/OneMW project.
As part of this work, I have been reviewing some existing BlueZ code and pr=
eparing fixes for issues identified in two utilities.

The changes I have prepared are:
1. tools/btmon-logger: Fix capability data overflow
  . Fixes a potential stack buffer overflow in drop_capabilities() when usi=
ng Linux capability version 3.
  . The fix allocates the required capability data structures.

2. tools/hciattach: Do not block signals in ppoll()
   . Addresses signal handling while hciattach waits in ppoll().
  . The fix removes the custom signal mask so signals are handled according=
 to the normal process signal mask.
I would like to contribute these fixes back to the BlueZ project and ensure=
 that they follow the project's contribution and review process.
I would appreciate your guidance on the appropriate procedure for submittin=
g these changes.


Thank you for your time.
Best regards,
Bharatesha
=A0

