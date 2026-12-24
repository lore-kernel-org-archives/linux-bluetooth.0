Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082128;
	b=L+CQIbTUxKS2DexSGmuzWRCuh0fc86mCl4b6srlK7zrF0Ne031o4in1VlXlA9tAK3Os9
	 Cyki84uKxP3XGyNl6MGbS60V9792hTiiXH1ZARNOMptSnH2TY0dwrU1Ik0fg44ltTDgs1
	 Oboffp/bJiMwSKoh6cSSjvDwUgi6b8LKI33Bv5Ng/NV5MJJxCS+UJ7t2NF/gIh29gsMPI
	 x84Se3v/Hvj8mkX0urbcR7nNNqR1DHn8NCml2djc+R81FrIfkg6N5Ww8Lj6GL3Ds2WgIL
	 vAW20QPc75X1O+NTvIABLabtFnRughBYdFh+qlcomEd724DeTR4O2IGwHLeL4U6GYmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082128;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=TPGAseYypXVtWCSQkqWPgqlBxOl+daaTsEEs1Ac44Zw=;
	b=tPdPq8T+uTw9WFpXBzKV+b6s7YHXfm+n4x5SGnymjLJPtdu3zdhdKsR0LsLJfOSkizQy
	 NUOz0tql3Ag42AG7xtcJ/zjPGmAbaYtEYZuMiViUwbwnUtfdZAE5XsQERuWuKBJdhuK82
	 lhjRUMz22StNf7h+kdYUiNA2+sZpCCqIwmUGXchDwFpsshd7ymdIsSgxym7PDwOMfhJI3
	 nb1lK5zsEydyhUVu2ovsxZrJQhRCNKgUMJGRPYeOKG/NOZ8vqQ9RewT3zxpeoNNnUY3jp
	 S9HxtWFoUO/ygpfaS3GezAxW2SjIHrzAYWeTF92tSzSbivYF48rqREDEFlzQqN8nntA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RSIfLzOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013045.outbound.protection.outlook.com [40.107.162.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB4606A31F;
	Thu, 24 Dec 2026 03:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RSIfLzOB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GmI9vdVCH13fUqCpfNOzyKPTyGBq8PsDIUvFKrvLbl2XV1QFoITUENHaIwyr/svp6086e9jifYHHUIoEFL3E9TuVcKJ4Kdc7kwYf9pIhSBHEZ45jRKhD185PVZ/+c9mvevDLEJlTKSqDU1+jJ9HW1+OkYG6mSQaygjEFq3RdehZwzyUerHJbNe9hB5lEbuqMXUHcpIo62RSs6W49F0JkAt7P+SgOVGD3V4z1OBOd8J5E4232eq1PH7ymkF9VnIA1tBXBzUoK94PqqTY8pzh6DgAliefnvQbvSY+DbiqPl8dScIulv3zDVOoRfcb1BXyreEj/RIZE64ZNM/03zj0F5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TPGAseYypXVtWCSQkqWPgqlBxOl+daaTsEEs1Ac44Zw=;
 b=CaPgaQ+Pr+X0a43LcGRDlXrmDkaEmhyKvIH7akT4Dx+O7uyLkmleWmmoX2pKKJFcZKNACXhoOmoFJpKH1GzHlROVAu7A9YS6eKQQmTDMEA2KmUHcqg7BvSGeWC3qOzAwACh9eVexvCc9y8XrfmbVSDMY2S44TJhBiE9txtMDD6d+Bp/7Do7rxmlfT6dIT8+n6ELhKF5gHthgxQb14icAjyFJ+f7bCmOdt6jPX8vu5GVbpjCRCrUPGFkHTlWMVNHKVcxGiIzt489ECuZy3xiRP8zafizwJIonNU/VlL0776Y2Rc4d7QagjTh+HUMg3wS6vmVbngELfuvikOVTWS4N1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TPGAseYypXVtWCSQkqWPgqlBxOl+daaTsEEs1Ac44Zw=;
 b=RSIfLzOBCr06R8TtyUjFe8T548B/c8boJ+FHqRFI4FCDAqfa03Ervq4mYwccewhodBubviOsIzvhkqvf/2qoa+W8wfHINEC2VdgYHb7efs+VF93qV1F4lPD+1FINFzzhAY+KPcRYnJUKw7FqoxUbgGwxAnuoCFllemqY2dxQl7AAJVIfFa8QVo62KcqS8AsUbD9XV8X5xJTNqJNY/JzCiuCZrjxOAiH2sxEKUaBhqBTmGCne1FTon83CpNaIxlZ9Y9pMf0fESh2ByFfCXyvonR2VMNG0TzHwBtAWJD+wR5YvI6IBaVGCnIXkL7de3rquUdJDvVkL5yakZ41xhi47QQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com (2603:10a6:10:1d2::6)
 by GV4PR04MB704587.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:15:24 +0000
Received: from DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608]) by DB9SPR01MB71928.eurprd04.prod.outlook.com
 ([fe80::7de0:d305:dd70:1608%4]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 03:15:24 +0000
From: Alex Zhou <alex.zhou@oss.nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	sherry.sun@nxp.com,
	luiz.dentz@gmail.com,
	marcel@holtmann.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	neeraj.sanjaykale@nxp.com
Cc: amitkumar.karwar@nxp.com,
	song.xue_1@nxp.com,
	alex.zhou@nxp.com
Subject: [PATCH v2 0/2] Bluetooth: btnxpuart: Fix power handling and reopen
Date: Thu, 24 Dec 2026 04:15:17 +0100
Message-Id: <20261224031519.1159248-1-alex.zhou@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P189CA0008.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::9) To DB9SPR01MB71928.eurprd04.prod.outlook.com
 (2603:10a6:10:1d2::6)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB9SPR01MB71928:EE_|GV4PR04MB704587:EE_
X-MS-PublicTrafficType: Email
client-request-id: 32fc838c-a0dc-4be0-a4ea-fbefc805354a
request-id: eefdb683-b1bf-4ded-56f2-08df616c26a8
X-MS-Office365-Filtering-Correlation-Id: eefdb683-b1bf-4ded-56f2-08df616c26a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|366016|1800799024|56012099006|11063799006|6133799003|18002099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CmwTcoYc2D98WA7G0pwm+5wAXbwLOGJ3zZqqwGESKhRZKqbCvwtARyebLcSkc6zOoO/dLbGysJgaiws1Rrhxaf+UNEEhaauU2DPOphmtR1j5RLayPi5QpUgupCWpR3TyvHXZIcKbVSgcIdQhcUDO26o6F0OPUhCAP5o3oz2Cp103igNjwknu9rFXhMXG7QaR5NjpZD6TYbBE6Z17UbyeLoFVGLF6auCLKPe6cESWeN+sFsh0UrTAYySU8p4w5ErKKL6KNa6BVB6bg+UqoRT8ekNV213SmKbzgepLRLX6HByphaF7GFOjarwn+g7FfeFZgZsuFuT2vID2YO+7I/fRKREuVizzepiVmlx2Ao+XBQcdWX8aj6v3PilJCL61PgVcd0RNuaHJjA9jl+KG6NXIrv2tAIF2eWl1fMfK7mYPolBmfUs5CvkWLQZFAXn+/lmEPXn1rGzm5je32zePIFaLc8zf+GZc1AudxAx5m/e4p++r8luRiX0C2FByW2mkcAryfcDR7WiJS2Maosy7bLHwsIBVTtD+q4AkVBfb6ufVTzp+UxWGwkuuratzvXcMbstP0XpgXStq7+CVgyaNi83V6xkYwN6yGJ/pumKCizXpdnGLTK+NJGGLV6wLOpTPCJlN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wdknil8jAYDHXSXGhqgcIw1WUeKeU170+AjDzFqH5MQe+JHUXKAU7EM6ZiXC?=
 =?us-ascii?Q?mpbVwirN3FU8Cozwy+OfSj3sbRvSV13HDAIZ+8UbrxxMp41vonSakQd3RJ1w?=
 =?us-ascii?Q?BVZeayqudBj3qgVk0DGz69ahu+j21RAnwdPsycDHF/mDQSzCVCw/qP8ANpdA?=
 =?us-ascii?Q?mly0WFMKzKkQKsqtnMuq8TO3XOqW+0BkkSgwd+s6W9ekycwm63DjP5MQ5Qtu?=
 =?us-ascii?Q?NvomHdBfgX+APt4jGUhbKxeJQKJYz7mKlGjwt8GBdX+yJEenSTB/VdAJSt66?=
 =?us-ascii?Q?actRDW5no1fT7Rz70Z+r+yOnohm9MAmIrvjVEnE3Yx7tDjpPJPVozReoLh11?=
 =?us-ascii?Q?JPj/RXNyzrLfXcIC6tVUWOP2bel6bLSu6aH0zbW/1JnUQW96L4xWfiLOuRUp?=
 =?us-ascii?Q?rcq6jQRTj8zno0sSA97iBM+3Ox8oldpeNGnZgapr5dQynU7e9fRjZ1rkBGsq?=
 =?us-ascii?Q?cK7K85u7DFip5eJsp5Oq43y5W6XcXuxCopQshCTiujrdEIwi+Gd9lIRbIOZl?=
 =?us-ascii?Q?OL7RIHkqyiIFjmMp4aa1Un3Y7yCvk+H46P6bMIuip5amzBRmZzUVo8q0zVOi?=
 =?us-ascii?Q?7kks+SKch2391a9UDIe9ehcTNersDpMqm+skLTrneQfI1PsloI8z+iz7XDHC?=
 =?us-ascii?Q?T9Mmg3580PTAad7mWzeq4uQ2tPg72+b0bT318QAOfHMEdCMR8VnCvdlBv8DX?=
 =?us-ascii?Q?4LMeygBJaI0/mHGvx/ZG+sALcbTptkzSS+6aQEg5BcC2rvdbvum5TiOxGWD0?=
 =?us-ascii?Q?RiOhQEtPTW5Tjhhhd/kqC9Cb6GxmsYkBTkRry+hXWd+J/l6ZTwaDloVBZzq/?=
 =?us-ascii?Q?3oSBfv+JxTJ/MX5CVFXcsHOFYfgQqytAA2FKUG3YxKOpJK5tmiYNQUXj4lpG?=
 =?us-ascii?Q?CHeajo6+zSHkK8b2gjMlR5md+nBrOWnXEksfyXCKJS14+V8hfW0+Tw3nSWjI?=
 =?us-ascii?Q?vWgAgDp+zslozlvngjidZ/tVZRC3C74wQgx+mFISCg1BBclBERaSXzkIK+Lp?=
 =?us-ascii?Q?0Zq2xn2pu7RtXVadgV/V22c0CB5T8PRtfSu0oGSjEXD0JO0Nng0ofl3OfJgk?=
 =?us-ascii?Q?WIptayHrNoXb7ke7WybjWS/5lCWjPK+1E2IYDqcRo5Ui+2sQjlYnmHa8NFM2?=
 =?us-ascii?Q?zp4XzmxUaxxr/W+dkgs0+T7KlyJHDYep6uGMPu4n0AuY+S5xO9daTT7OOVRC?=
 =?us-ascii?Q?ps6JuTzranJ99GUbwxvdzaGMxYnppW5ELxEwf5wNzM9EjqaZ6enLOH0pOLeo?=
 =?us-ascii?Q?zSjcEJWWRGkx5uVjY4iDl2sliH8xP/1Gkec/qAfcum/E/sto4BeQTN667haD?=
 =?us-ascii?Q?ZeN2VAYWGUFdjDlCuyK1xXR/cJLxY6xMneJJ+5PMbXCQDrSocY2goU/yC+Fm?=
 =?us-ascii?Q?5DHGIDfes+3NaNch7MbawZWk0htvMj00KLzJTtdj9137Mof1vDWhe2BcIvzB?=
 =?us-ascii?Q?TPXsqZ12233rKwf6JV+CY5HwY9JaNwXiSHGj/JrWulPUwN7THPLobOlPCJKb?=
 =?us-ascii?Q?Czv+QapYYM85AFnGtV2eqJJo0MT2WMEpJYG2l55WNRFAbwmUROjNVznxhFos?=
 =?us-ascii?Q?NxEfoG0V2NnWXBI0Ga46OfbJn+9Z3fwvOIbyHjoMmgxZKktjPMn4gSg6AoM/?=
 =?us-ascii?Q?MY8rpD8xduB4emq0sHuhU8G6jBjAaQMkbFmNl7WVUzCkGF+JmqtvP9cZG9PN?=
 =?us-ascii?Q?PkXuyovi4HeFlx4EZmLLRmTMzmaaqZhg8pSnafGHbLwAUXOyK7Uy0iLre//O?=
 =?us-ascii?Q?bSGotz0/YoOiPjKIIqXzpJevrayvOahYMPY9C7bmJi+Hd1M2/8U5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eefdb683-b1bf-4ded-56f2-08df616c26a8
X-MS-Exchange-CrossTenant-AuthSource: DB9SPR01MB71928.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 03:15:24.3995
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ppiSnZKGYTODRRvIAvfE5hPCt17QDN6ZcANMoGJsGHNHa4SRUqD/tQIeuSuTs8kb6FB9/QGnk1tMGFiM1KQRL2GtaKeKl+mOFAos7xHIvmzWIp5JJ7A1qj5LUV8qXiV9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB704587

From: Alex Zhou <alex.zhou@nxp.com>

This series fixes power-save initialization and power/baudrate handling
across HCI close/open and device removal in the NXP UART Bluetooth driver.

The first patch initializes power save before HCI registration, preserves
probe errors, and unregisters HCI before tearing down power save. The
second patch manages the optional supply or M.2 power sequencer across
HCI open/close, restores the correct UART baudrate, and wakes pending
waiters during device removal.

The power sequencing and baudrate changes were validated on i.MX8MQ with
a Murata Type 2EL module.

Copilot assisted with splitting the patch and drafting the changelog.

v1: https://lore.kernel.org/r/20261201061237.1776685-1-alex.zhou@oss.nxp.com

Changes in v2:
- Split the power-save initialization fix into a separate patch with a
  Fixes tag.
- Leave device wakeup teardown out of this series.
- Grouped power sequencing, baudrate restoration, and removal handling in
  the second patch.

Alex Zhou (2):
  Bluetooth: btnxpuart: Initialize power save before HCI registration
  Bluetooth: btnxpuart: Fix power sequencing and baudrate on reopen

 drivers/bluetooth/btnxpuart.c | 216 ++++++++++++++++++++++++++++------
 1 file changed, 177 insertions(+), 39 deletions(-)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.34.1

