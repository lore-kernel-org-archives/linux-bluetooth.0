Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797459899;
	b=OhngjlBMAuhgFXgaOLwFJ1Os4CSBMnZ6CfQin0mARpJw9yUVoxt4hU6bxkMjKsnBX81E
	 XafPIaXA0wLza0gUvQcxTPa7ry23IbE1xmcJTMWgx7Mjqu6yWcMEsfE/RcbthquVJaJ9C
	 Tsb+q9NaoZcN0n/wmQUP7P90d83L6PzmyKiBUuOpYY6irR5o2GzN5tB7dAbvivLL/4eWx
	 OwMKSieEC+Cx3b1RpK5pBn0x+SX2wD2mTjfEG21GHLNZRzuVyk2y3XcL/88HYKho/Y8uv
	 MDfh+bUS8tUVlJZHs3TET9lFko2C/zWWXjSXp/+6t/iVW2TlKEJ/d6wvd9LGuO0QV1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459899;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sQmpR3CYHBMSBr5Qxcx+XYqKvqjIyIuHiNzivfirLds=;
	b=aEnmpI9LfIUcLzla36ZdnZf4NwOlzxuIQqG7bUBiaEBRTctEtaRYKl+83GOQKLvHWhgK
	 SH0vnQRwzrvvufvcSM86Lg6KwFsKI3s+rQc6RuwS7gtBS59JOSJ7rTKNNdUL/lJY8I57c
	 DrJxNVLEKK1eI93WL5DYCxfVHE/a80k+k8lMhzHL/wJgEen0MYC3cJpJkBDKM9nru0WHP
	 tbKFXotDVQ6x7++sjMhX95NURe7jStHysDVyHPCiJAP7v/W+Mjq3pdnN4cwBPj9GC2eHd
	 urmo/BWSE+2RvoFmn4wU0PPOm9qOZHcgafVL7GzWHaHh0L8C8Yq1NP9NxrfMvgnx4Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=oKRKZUMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.64
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011064.outbound.protection.outlook.com [52.101.70.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD7F606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 22:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=oKRKZUMA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d7EwXmgSdURidRsBnxu5ci3jg5fowQ2VdlEF97RvlxVUl4SG8ZtE8kkR8R7nyAzeOovV1Qje4+t5xUYYRgzmWHO/L9z+GebX5h/MjshviWs96Wr06LQFQYmU5wK/j87mfEacyVWpG59C3QbRBSxAsBJpafAkxOOo0en87jz4AerxHpa8p6o1TBum9TFE4bgRl+XG4N1V+3e5xUskNRMqHr1+gNgl+U9imXFwVEWJP7bqsHs/8X2PvGYdF6SXZyZbDqXJs06StuLT3O3XRgPoCNB4UlSzORt+iZ7qJIm7jrFgueKLKATectaTGqH8rAsPo3418r/lk5jV9gJzPv9/iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sQmpR3CYHBMSBr5Qxcx+XYqKvqjIyIuHiNzivfirLds=;
 b=PV9JAdHFBRYokVFqxLvmoCccb5fblnBzZi/nsSmT19BwzCen7RZFdrlOVmpNXd0FMuQhN6ITbq1O7FtaCuEu/uaJ9nLRlZ4rg8UzXh7HOBOT4yCLd2I0exoEKFB1TOE9oqVY/CtoFXaav9GcbVOb2oNNhFZl6kz1RgNbtnYV9PEnx4HYg5My4SiU7LbW2NhDGQQAsNtL6FO7RHBFRDfEsJMiFdF+LHThbPlMJj1GvDib87F+xABhp1NBi3ZGcuKB/FmU9jfVkKWH5TarX16pieTr5DH2OuO5NbZeniJoN4ukK8xw/hwF71WXgU/OX6cxkhk+DZomMnxhC1O2z3V4cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sQmpR3CYHBMSBr5Qxcx+XYqKvqjIyIuHiNzivfirLds=;
 b=oKRKZUMAWzmVxGzvga6ef8DGlPiZ9SmY6C3e357SGCAYQFo1TFj/DVVkgDuH2u3dEkO/qRzcI11tIuVgYPTeUza5395SEomBkuYHDyoHCBYLrmeCr9JmpRZmM6jPqjsi79cJ/DXVTJDQhK7EHBbJL+5jQ4dEuCW2vwPUqLEtQ/k=
Received: from MI2PEPF0000169F.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::4f3)
 by AM9PPF2F026ADAE.eurprd06.prod.outlook.com (2603:10a6:20f:fff1::984) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 22:24:55 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com (2603:10a6:298:1::49)
 by MI2PEPF0000169F.outlook.office365.com (2603:10a6:298:1::4f3) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Wed, 16 Dec 2026 22:24:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 22:24:54 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 16 Dec 2026 23:24:54 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] network: Fix leaking the BNEP setup socket
Date: Wed, 16 Dec 2026 22:24:53 +0000
Message-ID: <20261216222454.3823960-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 16 Dec 2026 22:24:54.0161 (UTC) FILETIME=[46239010:01DD8DAC]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848A:EE_|AM9PPF2F026ADAE:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f9ba756c-cadf-4d42-3b38-08df5bc368af
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|36860700016|82310400026|18002099003|261028144727099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	Ih3pq7jUyFqRsiVbhhFMwUOKDVNIMdTc9tazbQkXMCFDjMoUe/bplPy5my3q1nAlhyeImKHPnwrOg0kZWjfKp5efnQC98GThXgcGKdZjSUZyorZ5TpNEdFfi+jAnDLM+Xo95tf3bDs3QQs6HhWwLmvagsIabIfNj0mpczkkzzElP+/mJrD/auTogk595fM2wgDP2bZ+zN4MCCi1hcgZYURQQavsNxPWRK69n1GxLzU3wp0q52L23HUkCXXbqR1WMCH7BHGsWTped4E/EJBY7ZqJ51XxEYci/xrbE2vFuERJVwVTCdpGEBEzEslbdSsvmiydgr+bIG2hMbX+IQzHsc9looaDZqfX8kKsIohAgF7P//aSOtBc6ES/li0/MDMUnt4qZ7mJzcGd46S1Ljc0K9XWdQZvbtuFccSGJh+yJU9aV52NTLMJ2hhm1xz/klvud/D4n1uxqmfFOwqVoGM6wiAemrR4vSzaY6RieX9zpxYqMXL/STubcFFuPE7CyqVtRBXaCdEItBjs+7zzPKiqeL85Ftp5yyJIAQ1qwucOUMpacGqqLWuuzyWOItSaURtW4Y1NvDEsmZSknj8qwmRReBGP1wsV2rmtWoOAERwcNC8nPcGsBtJwnNEYzFBL1QU6x0/8vS7F/OWDzIlEqJp99ETbxFr6yX8/+H1izy+HcmGGxWZLOMf15PRHMItMQkgExpiVvnehm34s7jqyaUOcp+A==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uE9Jyjs8CBLacpY0tvjnExc47Hq+irc14B33M3yj9NNaiLZMPcUsyn1+nnZhleGKutdEOiCZIqwePkF19OUS+GK2vIgo7+5i9bKoRPSDxV688xqOLL0L2XvtmE1m//0OFVyO2HNjyKHMXN7r3fMIa9qUOxPvCJBcCboVlfaoCNKfQRQQxmEfmazIb2aLWYYvnWDPo1M6DXbNJrChdLmlX5Za7gPQzBZNTnSQWWigDK9f4OWmVnaipj9G7K4e1/Qc7PteDWEw1lg4FxJ8x0A/e+Xj3hZtyJ+M94ilmxGsEgZ7mrFcXWtj79fvoifKtDfqcMLTOyEjenMwWy3q+wofJdtN63qfH8ahhpxAyw+hLEGNZ9Q2iMOfTAHBszGzSPYNpJ2jSw/jwvnsfOps+CbwcNI9OgfDO6Z3Al+J9uGip52Xq67jkAUKiA0FFqc0783O
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:24:54.2763
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f9ba756c-cadf-4d42-3b38-08df5bc368af
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PPF2F026ADAE

bnep_setup() clears na->setup before returning FALSE, so the watch's
destroy callback setup_destroy() finds nothing to free and the session
leaks together with its GIOChannel and the L2CAP socket of every
accepted PAN connection. The kernel holds its own reference to the
socket once BNEPCONNADD succeeds, so bluetoothd does not need it.

Since Linux commit b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel
timeout by holding conn ref") an open L2CAP socket keeps its l2cap_conn,
and through it the hci_dev, alive after the controller is unregistered.
The leaked socket then pins the controller index: a UART controller
detached after a PAN session and attached again comes up as hci1
instead of hci0.

Clear only the watch id and let setup_destroy() free the session.

Assisted-by: Claude-Code:claude-opus-5-5
Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
Tested on an NXP IW416 controller attached over UART with hciattach,
Linux 7.3.9 and BlueZ 5.72, acting as NAP: with the patch the controller
index is released as soon as the device is detached after a PAN session,
and bluetoothd holds no socket once the connection is gone.

 profiles/network/server.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/profiles/network/server.c b/profiles/network/server.c
index 03cfcb3fc..6b46de949 100644
--- a/profiles/network/server.c
+++ b/profiles/network/server.c
@@ -375,7 +375,8 @@ static gboolean bnep_setup(GIOChannel *chan,
 							packet, n) < 0)
 		error("BNEP server cannot be added");
 
-	na->setup = NULL;
+	/* The watch is being removed; let setup_destroy() free the session */
+	na->setup->watch = 0;
 
 	return FALSE;
 }
-- 
2.53.0

