Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220789;
	b=GJJ3yvi3BXU8j3BS0Vq4n+k/qplZTi/3CEOOJXdk4aLlM7Yx6F0ZvM5zs4Rdac1EZzvg
	 umuE5MaKRUt7LrgqYyZjYU1360EOlX6lDfyQ6PK431+ZZR0+vdXqA2kkDbxQ9UCe6KE+e
	 D7lMMouQqd9BKN4pjfzIMLSv6I1v7lnNrfM+/Bhc24gMF2jvejDTAtG/LjIyOuaAs4MRI
	 f1Ux5GyxmhL20YIbStJt/omzMHNwi0PJn2h9qxnzXMirdNXDJm9UQ1OfXWb56FEAc/mIG
	 taeAbfNY8GH/i7uKP+30hxOH5X+ybYI+l8XjGOy3Mvp042mRGBsDeFtOQwTIVQGgvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
	b=EWe9J2QQjn8hhM424bIuh/gM+1u0+NE9Vd3wtVVrVMnI5DSiNEBsMpxy6uaMu2eYnntv
	 wUtK0UVrQ5ReGyHF/j7Dk4G5PjkJbnVsqmWMoEMoMzYtLolceBBXK+6mtuhlUVzrd7q8q
	 1BzvjBD8nlAAl/xOi+VQn4kWFlIqoNVLzOXahR+0yvtkwfMoHEv//6oMB4fQmq+fjT6rj
	 Y0B4iBsBw/VdMCPcsPhIX+XMYPGKUOMhBgMMf3BaJn03v+PmmR6cUbnk8PyC4K/DUu99R
	 6Te4LWG6h4kopv8rfCZqP8+/nASbUuedcu/YTlQJUZYrtEttbr0Wxo3/5OEywHXAdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z8/avGax";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE8C606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE8C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8/avGax;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CgwFvYvN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3eu303202717
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lgRujLhM7aR6VRvSTbk9Xk
	BfkSIfH/eGE4TngqXpp1E=; b=Z8/avGaxPYf7i/fs75JxOgAN4CSCHd/dw3tmkU
	mnH59LmqLh/VrCZPNS8y8Gd8C+SDzifXX6KYc1EC9IIC7Zouho/oLgLur47//la7
	y9dbhqqd0CP5D5RKK4SN/9i16Xqa8oHFtlvdPN4IvooYog/4tylte0fVc1QMlgEi
	dRdOUO2EiGjj/IwRSksmuSIqb8R9teZz3N+hRkCFgfS+Vebsi17GdIJlcnLKGmCC
	ZiqjxVRZoU5/k3lRgl6Wf+Ao7kAnq41tRbsqCTPprDNHxXoIfHkkUF5WxHfcNHWU
	CsZot8H1TcRJpV7WsGDtkXiVcHCf0daRW9UFQeaEQi2me9Ag==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnva70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:59:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389cc5fdf42so248217eec.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 19:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220787; x=1797825587; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=CgwFvYvN1wmPnPxcaOQln7uNMsQLO4MDt+qG040UhC3lRMw3Ldy+mvSv0WjRIHfTFt
         slaxvAa05XxBNMvLetZ7IOyaFuyJwsA5gjfzpDEc7Oe1x/s1NAbq6ewcaMF2HGAtVNwh
         1cnKHoMW26QStoBAPi/D9n60mUxBSHlxjlzUrNSl46uQY0Tj+yh8HT8H7ti141yEYlgW
         18J/8jjq7l+pxJVPxeaV6tIYpdqWiLJuUxycPAHqVJ4BXaPQjNSjquT8d5ITaQcHjkXi
         P5aBMCj2lFss1nJFMQyJkEgF07vN3OnXVfo0dlPjnuIq54F6tkXlXkPqdrRgRNXLaH5z
         rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220787; x=1797825587;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=Lv390E3jlehLdW/71XHMOaisutQcU0ZZ6qeGmyoQLGv3J+0difIGHOQsPgt0yY+HE7
         6dbB9faosKbdnKgrT10drGb1yyrE+UyxhRMTXUlSln6coWPeyIvuBgv0SjEqihUwx9jg
         ihaxxAS1oiFkU4f5BI2UDj2J1I71u6BdGadg1n72cDhXtMD+aGw2dXqSloAt+S55OJi/
         QP/hkxWhl5q7AaB2IS5Wirx4QLeCZoPw/fiVWfH8nHXB7JrVkyu5eQsnLzdHZ67MsVuK
         ++KWHX8RtzSKH4Js/T8DuPrhHw7w6f4SCR4RuknHUxLzitClDDSIyGHY2UsCOWskbLD7
         mGoQ==
X-Forwarded-Encrypted: i=1; AL+hErE+eeEtpIkM6Eo4eVxKMHJo9dsSYDTwvslJUrNgbnxcIi7bq6wkepvRmSZU6s+WeV9qPEsSeA3S5Kk3CUaLavI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGyXQOQ33tC8sALRTjiRBXtGuyXnoffVGK9B9GQ2mbTLvKl8Sl
	K4aKgvxwDRvtsXbpCkFp5P1nlpXklvRHWk4qravdZ8AlnFCSJYC+L/fvmBaVRjxpX3hHCWs6GxU
	jT+AtNfSeskuc8PjUWXHZ1eFSbDuGD9ZX/AEoLG7O82+IvEtDDO3OCGa9QQAYWgEuOn3AeA0=
X-Gm-Gg: AZFdTZeBbNJRzktsrTZisKFhpwMP6FPBnWNszUV8R5qwN/qT6aHHX16rBoCLeQHRuF6
	dV8N8cuvVLeGdK570U4+hNDgLWekGg8hKSFvDbYg6gm0JKL53D672Uh9dOY2cNcadfHwi6SBDt9
	Y/af60JZ5WKtF1n2yZQYNAO9bDY8xv/p0rxNAhADqABJH0+4xvRYE7vRAst+1B/RXh53MTpvJpr
	m3/4Qn1E2fTApCvoRPymfN2M9PFPCa24gI/g1OUEHHg5fYsATMkgNVPfxMKKSLp5X/SjAG7ujzr
	3AvDwRUKJ3pVi0wMv0CbXKb+pGcWuK+bVDrtvvDM6ot2E1oTxt9GvTKK566lwyhkYusecKINla/
	LUvI1pYNFe+GjK9nazGYoW20/mLztUwTeqYr6AFoOn3WQfJs5a589zE8pkXJ8HNDFlVvxBd/T2Z
	SygGwAE9Ox3ByJVPQoq8vI
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686585eec.0.1797220787296;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686555eec.0.1797220786798;
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Sun, 13 Dec 2026 19:59:41 -0800
Message-Id: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK1pH2sC/z2N2w6CMAxAf4X02ZF1EgSf+A9DDLsgM8JwBaIh+
 3cHGl+anPT0dAUy3hqCc7KCN4sl64YI4pCA6prhZpjVkUFwkaPgJWvt69q1I9NlpqXSPNcFQrR
 Hb+JqL13qL9Ms70ZN2/lmdJYm59/7qwU371dF/q8uyDiT2Mi2ECd9xKxyROlzbh7K9X0aB9Qhh
 A945B4jtwAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX+25Q37BPOp/B
 hm8I7yGT3zAZ4wZ5CKWHS4K0KxjC8zKJNysXCIQigC4nA5u8nUAyq0V6mzo+lqc5QGKGaK9oYEy
 NqFvdzJQ4g9yoGXMLjG3u6VLkOL4DSDs5D2ZW1NcDasLZFMyu6T7gsDWeVyjsbkxf9kqQQzLgUX
 9nAb4Vd7n13ZvndlRjg9XfJutMFfFrkP9dDp7YpOjNqCJRWZHjL9B2BWvvB5yM/QlVXwFXKgRvs
 9KNOg2JYTrKzY9sffbsFtsoTG+TVqkF6tdwIJ930quFvwpXtBSI3NDgq5tjij22RMjt4iN79sjg
 dMDcxusbDn1ZMnvIqsd+FSK3bGrclYQiq1goT+1B5dKLS9/1bBcUV6diSxZf9sSs4CUiintHLLU
 nJ8o4/hVmJTLg4hjLwDWfFeSoWmw960mGszprT7YlBHfGsF+/LBD01NDlEWpjrX6mYeX3EMwZ7C
 3Nou/bWJGRKRkqGYnuA==
X-Proofpoint-GUID: WPsP3lcSOZ_MSPlm5ywjQqOyH7iHp2TZ
X-Proofpoint-ORIG-GUID: WPsP3lcSOZ_MSPlm5ywjQqOyH7iHp2TZ
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f69b4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=kORdjwJBanyN1-aTAjMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX1ZPVGQ8je0wC
 qMaOV5g9McS870orYCz7C2E1m74p0nqVUQkAyuVssmpNQd5TGjhPztca6VCXXm+uHauSqKPByPV
 bwy+wojeg6Z+cPEG295fhJBIDGA9mFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to these Intel controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Changes in v2:
- Only set the quirk for the reported Intel controllers (Luiz)
- Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com

---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  8 +++++++-
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 26 insertions(+), 4 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

