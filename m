Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934582;
	b=g5cT56tLeq/cAlnYcBSXgNBUl1NHVV9/1OY+zpeo9X/xPvHnNrOuLIj+Q58FIcSOeKbW
	 pHbFzgnYCkA92myT8iFoort8Pj27vp2gRGtVCXNJswg87yTf5b5N5yJIf4xc5JkJfMD8R
	 1mZ/ecaKWyGNWHns5iZTIU3gNxiWTweAxIIXBWSSI6B2IlCxsbOYeGXkq6O5O3KEQa5+G
	 HpDMpzzKDup3tXrLH1mCi6Ns2FMJa4M2v+KcG9zl6V75Al0pfaF0QHyAOev80lSLfwjPa
	 mlL26Pu9kt2vcKWN/rHza7KuGIskZl3zBgOqhZ15T4roBXezl40zYG7CMJCQ9hjX/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934582;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=txjWlr7LOcM1ASXPTCMNLOa2XQsbDpA5qw192iIbigg=;
	b=LVGPiO+ytN2fr0566EZHUMe+fvaIbibxDWwt30Eg9gAzszxZJQOqbWC0cm964FCEvf8t
	 kDkdoFjN+GBDm4j0uvYtIF/D7LWVT7T0+juMtmKOkwNlNZCfBciNhfig4roUphvXg0npD
	 M1yvghxdmXOLK6k/3erIYGyKK98QV3iIRpicdh7A6HbEv3uW3CaeV0AJQvs0YI2gCrPdr
	 gsjomNN6upkOUBYHYXqhPa06aYJ4UHOm66RYLi4SSxNygqA3iM5Sj+U7noVK95JHG2mRK
	 ZTPkDXxQQFMKCMcJbG+6Mn5jhcxnIK2ahTbBZ1vrxvKm5hjbmNexQaCziRaJy+hLmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nKcOZnfW;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC09606A33E
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC09606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nKcOZnfW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797934577; bh=txjWlr7LOcM1ASXPTCMNLOa2XQsbDpA5qw192iIbigg=;
	h=From:To:Cc:Subject:Date;
	b=nKcOZnfWWfAlERKYL/Zo1OS1pABUJBwqaa9lWTF1Ucv2oWuKJHZIFtvoZ0Qlpdfuf
	 LU1rd0bGEMUgvLDvtEhuyEl3PGuOK1GQ/gNiykzcjmxXefhv8D+uNFMSzix5cM/8HO
	 yJcwpAqb/BpVxxjofsPqH2z+3yll5G5CPBZ5KMn4=
Received: from caitao123456-pc.. ([116.128.244.169])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 40E82CC0; Tue, 22 Dec 2026 18:16:14 +0800
X-QQ-mid: xmsmtpt1797934574t71y4i9ls
Message-ID: <tencent_09E85487F85CDA00866D808DA7B6776A0F07@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJhayhY372OnFgRXZLyrbil3gDbjm1WOhcj/y6haIrMWiMXRCK6h
	 9bqhuK2f4fgP7fuF3vLV8rTOM17Yr8LbGvPgyFB+DAEyC3lkENf6rGV1+T87hbJqgsnNMYU2RqZs
	 emslHKrhWxdDp4nA2e6x5HwuO1eU1GCH7eWATgu99j6cD6hRcvFAZA/yNCDiFB48AxRVZhRrsO9T
	 vBVgMuMeuhheK2WaPl0ukWUyxLqEznsAkAWlq0aZjAZHhlRBGdoKyuWPZZ/gTMW+hphaNSF2shQf
	 cvfBcHq+7Yt3GTUliz9eV6kA/7S5XOZE4CTTexKrugjGxhA3jOQHb662ZKPrfHPC544WxZgKKUGO
	 vVHUw82j8hCIGICsEx5+GYI2B7a7YHSt+90/LGIJqDVdR04FLPAjP80ROvIRUXiCo8Q5AxxQYAbQ
	 F/jIxb4E8qQQwjmFu7Y2VmVJ+iZwKQD8RWhvsxULO3d24DZ39m2o3GoY9fCNgl2OwfTXfufuH/8c
	 ly+hADmYPhnN6VOun4o2H0qsiUKPFnf/H0Q0+ph3SC50FwmlGvimsaUYHhc0yOYt1EIL4CIo1BX4
	 mZzJ98htQvM5Qsy2R/EVqmnmstw6tKaynLN0a/jbvWtwdb2+OOeOw1BHw2Jp+35KiTD5URzHc3G9
	 KUH3IzHfdQ5aIl65Tx91JW2Fb/HEo2/G+dKr3rWL0TuGk0MGQrqpBktCrAlfjN0BvEjl94rzwqqr
	 mn3+2eMtm+8gR8fWVexjGhWI0IXaQiShRC8/s5SKhOk+D+/VNBAQ8h6fBFBsMliwlQf10pLQqdWE
	 r1AWuD2qDTP3+L30vep0JKNpYp6q06qR+KGwOuktnZIY+xPfXxpwFU0SrXrMMCMiFigH2793a4n2
	 cpKI0N8iQVDUc+HPEotjTxf5RA/h6YKr6rOAyRdCiecxpb7vCRPohrk9rPWR0sKCtX5zrKpNHQay
	 UnQbi7vcn7QfXIvI53UiC1FTiSyKNxEkKw1fkqvnlCAPoO/ql/HD55QP8x56CGhlr2y05vAGV9g+
	 VLgR0+Sw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Tao Cai <294305068@qq.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Tao Cai <294305068@qq.com>
Subject: [PATCH BlueZ] src/dbus-common: Add icon mappings for Wearable device class
Date: Tue, 22 Dec 2026 18:15:45 +0800
X-OQ-MSGID: <20261222101607.324147-1-294305068@qq.com>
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

Map the Wearable major device class (0x07) subcategories to their
corresponding icon names so that UIs can render appropriate icons
for wearable devices:

  0x01 -> wrist-watch
  0x02 -> pager
  0x03 -> jacket
  0x04 -> helmet
  0x05 -> glasses
  0x06 -> pin
---
 src/dbus-common.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/src/dbus-common.c b/src/dbus-common.c
index 5e2c83d52..880b8bf99 100644
--- a/src/dbus-common.c
+++ b/src/dbus-common.c
@@ -109,6 +109,22 @@ const char *class_to_icon(uint32_t class)
 		if (class & 0x20)
 			return "camera-photo";
 		break;
+	case 0x07:
+		switch ((class & 0xfc) >> 2) {
+		case 0x01:
+			return "wrist-watch";
+		case 0x02:
+			return "pager";
+		case 0x03:
+			return "jacket";
+		case 0x04:
+			return "helmet";
+		case 0x05:
+			return "glasses";
+		case 0x06:
+			return "pin";
+		}
+		break;
 	}
 
 	return NULL;
-- 
2.43.0

