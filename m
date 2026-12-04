Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384934;
	b=CVXj2917qx0auU90JZ/oi0pNkKysDLVGnpJNpB0mY28GWQe2Gzup55rKl4wi/7tU03nY
	 3h1LZahgqLrUj58NGQq+pzjldd1tKB1EsokzacGM6gVKFamL/XL6HzoDr0PHb5/CRdmY1
	 cZB2LUmHsE/zVlbjQVM5FJ6AOvho0cS7uv41beSKQnlLBVwLyU+33JIfb6aP8RHxv/sLk
	 XTF/Lcl1pe0W4kRZRxJt9xjy+uCX3Zq2apmWsexUwS87LzkH7vKOPO4fxoy/0a8DUtaEu
	 n/1BlrecMUS1zkBuNXOBjIj24X7o5C5SrB0mRdfGpF0VyLdIddX+WstYx9uTztoCOPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384934;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:CC:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=/uXFojO+u5UbMhs3WIsN08PtVOig9jbKfzmPRMQqk0E=;
	b=hQc1V/PShrxEo/NWOf803Nk1o//f76MiKoLgJA6xdVINeyTqNjqyScMWxQMtDDctNtk2
	 QzK58Hu9Btryy0M3NlYoFvHwTp1rpCuHpY94gxAozaC0IbcQqMWiBn+NbNhKcXjAn0t7O
	 bIfOeSlqRBoGhXGfiYReC1njAkW6YxdkaAiI0Z/rjTkL98OJv0KfHk+m2XgBc44a9JCDL
	 egptKoaoAcQ4QO+s2tCVreDUvL5E5OqqYXNNkSrDZ9rguRr/hqttB+pts984AP+LtTQ11
	 t7+bIrRN66tQivnGamjfQcsxABu3fjfKAiO5YbIK04jExsT0y0egjlo3YD/xVU6Dvcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=W5WRcp+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0171E606A32C;
	Fri,  4 Dec 2026 11:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0171E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=W5WRcp+R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=srOLKD7OWi2tdCWmh+ZXBOpwtcQLrNyhsUJfxjF+n1r9TOqG7myyNffPc+PMbxGM1lfpGlWVJejy8dbbiChwxc3OcK77V41HwcQpwA4Tt+hdBkWqdBYndw5EhQs2LwOS4tuHxoVfvsLgJa6Jc7f4qWTTQ40nHHpNVKBgEVPkwkGJGwbbcrw8vlQAma5IaczlWW2N3sh4op/mB0QLgbWNekNIXTk6txtsUcSK1w1o/SiNKfFHaL5LTJv24fCgxxZVK5IawDp09SwTF+pv0ngu6ORKGwmtWs/pCOZUrgpDYrZA58GgSxwLHR3+kVXwKhsB1wvbi3S1BqF49D9O4nzqOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/uXFojO+u5UbMhs3WIsN08PtVOig9jbKfzmPRMQqk0E=;
 b=rfMRyUWnJN8T47I+WCRA4Wb4sMQrrwkFe6yg5ga/8Ge4Ttyc33t73jZVcLvcIZcosMkL6jn+ZCGH2lmb4yKwm01hwKG1bZg8MbU1qtayBCwuCFQSbBoaNvkNwfXde65fce4OtSb5FULYCCPWX/SKmfBgJA7c4ZiSErNhEQcEo7QfopvY1Zb3jek0iTVDW9+93TbH4SLiWi4a6L1NmIsdk3bnE2VmdrNyK0YOSdo71TQjD6W9kzryIbdYtLprUgaNcMGXvOuTobfsMPgshbDqW15VH7ZOk4SUnreepx+L7U5ipv91PDYzoozu7Nap4D4498DglJy4Pc8yvI/QkTDkLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dabbelt.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/uXFojO+u5UbMhs3WIsN08PtVOig9jbKfzmPRMQqk0E=;
 b=W5WRcp+RwhdIPHQ+iOZvIYyH4UPlfn/7w8swc4fEri7G5HLfsteDSAgeEF+M2PErw5Au6XKBnlH8T7MW8QVNTzJRqmRavuRcVX6QYtmTyP2gocV2qQQoIB9uqShm6etR9fK/0UEDQfoa4RrR8JheUpdUjtjisp5Ubd7NWQe/lWo=
Received: from MI2PEPF0000169F.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::4f3)
 by PA4PR02MB10355.eurprd02.prod.outlook.com (2603:10a6:102:270::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 11:48:36 +0000
Received: from MI3PEPF0000847D.eurprd02.prod.outlook.com (2603:10a6:298:1::64)
 by MI2PEPF0000169F.outlook.office365.com (2603:10a6:298:1::4f3) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.13 via Frontend Transport; Fri, 4 Dec 2026 11:48:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF0000847D.mail.protection.outlook.com (10.167.240.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:48:35 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 4 Dec
 2026 12:48:35 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 4 Dec 2026 12:48:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 31198CB5;
	Fri,  4 Dec 2026 12:48:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 20309305D587; Fri,  4 Dec 2026 12:48:35 +0100 (CET)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Drew Fustini <fustini@kernel.org>, Guo Ren
	<guoren@kernel.org>, Fu Wei <wefu@redhat.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
CC: Thomas Gerner <thomas.gerner@muenchen-mail.de>, Conor Dooley
	<conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, Kanak Shilledar <kanak@shilledar.org>,
	<linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>
In-Reply-To: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
References: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
Date: Fri, 4 Dec 2026 12:48:31 +0100
Message-ID: <179638491107.2002479.10656875846310974361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=594;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=Vb9UMvqCr9KjbGpYRPTOVF5Ldoo+etF2xT9KZOp8Ggw=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsgWWjFp9v47DD3TWjsnPO6777fwQOeNg73OK74fa3uUw
 +rExKDT11HKwiDGxSArpshyzmh79P7kf7pzpJ0uwcxhZQIZwsDFKQAT8VrKyLDtnmFaf+a33U9s
 /x9TOm3wac/nRR4LZLJOqwnG3LwwtcOX4X+NV/Jfp6s6Fy/ozrpvIsDc+NniReGFi3pie9v7LXf
 6rmIAAA==
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000847D:EE_|PA4PR02MB10355:EE_
X-MS-Office365-Filtering-Correlation-Id: a08b5455-15bf-4e63-f947-08df51fc877f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|23010399003|376014|1800799024|82310400026|261028144727099003|56012099006|261022105027099003|10067099003|261026140227099003|261022075727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9Cq1Xpp/fDUtSVmEih8HJtQVJd54K5bSM58YoqL9OR3AAasoQfF0tbXBKPOHS2oTk4NcWzgT04u+FfN/mZgYubEb+8LCpbl1IRkKw1XKc0j369GTD+8Jk/Gn6yC1HXqZkbHzsZzKtUmDw+E224zXBzs7tztCs0yZ1ORtj0vgWPvq1UDnWzjZHKc0e7PSU3YeKbbD4TWpUSRk6XBF6LeYEgXZ7gIxm2RlFIT+q2ukDNrk4qK1bC5xM1cdWmkEN4IloDmc0/Bg8UAjhakj1R14bmpyK5BsYz90G6nTyAtggcCYiVb/bEwRMhmF4+VfxbJUEYF2HP/85Nm7BWNdrgYWrlIGHiz7hjlqnzAyiXZO5NfYZBk7kIQetL5cH4GJ06cziGvUDCLM7/C2KtzyOYnxCiGhNLeGeoOJPKmpe5PRk1L0gpp/hPa2+UEhcKNVqhyyOdGPPljXcOtcA6Ca1jasFnkpfHjjjYn0LM3w33gQWMEMK8sk9SgLBJDM4DTpo3Fwn4SQKo+eFWlK38Z+nhfcwvyTgT+AsRpTUlprIlr+gInOqlEboCgX6u3hR1YlJ0okN6PLY+d26cTp9rbDkz5FaVVDhGnEMc2flOlije4GpRm/VIY+LKySFYe9pq7Blw0vx0cfl2rHHhmD8tL6HV7ljxSERKVceOHTFJHp8q8eV6XP9hwvV4CZyLraAPRrvl/zLfunAzaJwa+1XLAx88x3vA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(261028144727099003)(56012099006)(261022105027099003)(10067099003)(261026140227099003)(261022075727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ijkkFDrbf7TWZVMnGSq71/R48jY1soNoFzNlSJHvVVUge4np7YDLZdYpCmJrc8VT0G94Xq0zrMVtdmLhfxqepfAZhYwf59kORiGmXPasYMfcj19c87DqPQprIOLBLItlK13KMM60xMk4PWAV+0DK/SI3MV9kuwawmX4eTjfYF3xyYDSwJYOK62L/C8i6ExG9nv4HOP0HVPyWFHB/4JysoHqLF38lQS2qHdwsQ6OL9e3SXheCRTOhLEws7KlzKccmEmj8GMMoR3VcWdHrJXDTr5uzeqjJztkh/07WWiLlkjwVYCkBlWQAB/1b2nD9lr0O472eJwZJtP/8oGyTQ4PMcIhcqz4q3KTLskdRjzVEYX/8hQ0JMDQgkooG2Rdf7rnX+fgq5/sM4l2/kdpqFk/s3ezJkwfMe6JeHAdYyf09WnvBU2cFTjF7Qc4WJjyRucw7
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:48:35.6182
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a08b5455-15bf-4e63-f947-08df51fc877f
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000847D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR02MB10355

On Mon, 30 Nov 2026 16:20:49 +0100, Thomas Gerner <thomas.gerner@muenchen-mail.de> wrote:
> Enable bluetooth on BeagleV-Ahead
> 
> The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
> and bluetooth. Wifi is already enabled for this board. The bluetooth
> module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
> interface is currently not used because of missing I2S drivers for the
> SOC and may be added with a later patch.
> 
> [...]

Tested-by: Kanak Shilledar <kanak.shilledar@axis.com>

-- 
Kanak Shilledar <kanak.shilledar@axis.com>
