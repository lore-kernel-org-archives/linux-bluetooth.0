Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967071;
	b=J43QwwYlIK1atCCutbMX52LlTWk/zXrfIzKfgAUiVW0EK2ZJTJmzzSj35vGasdotW449
	 UJ1cIolEv1aC/PlMZJlPjvrmlwZMcpobbJRYGBt5kdSpxozTYiQEL/xyj16zRy+7zYQ4h
	 DXuwlFDwvotv1p2Oaa6Dfil3J3+gril1meCnoPOallDcRbQJzMXKgvsyJ9WIvEVl8sjH7
	 9gX6TabrzWPjcI0lzFl5KuWb2JYBXBgG7hNmo6tVJsAK67LFSuurEns43d2iSE914JgTV
	 2yFFavbS0J/BsVmgn1nWfAWtIJQJaJfoc65KiALQ76VdK1plYM3fSyj/TyTD5Nd8G7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
	b=IPInY2sO7gGdwyihb9+bPuk0OojfJJ7ybn/C1zLt32oAsj+zPU0Df1iMcJpI5N7fXThv
	 Wa2A+cQsPzZ+ynaIlIzlR17Nlh4i90WwxVFe+fyn7yu8f24qn+W3/mkSjiR3mWjWexL56
	 IhFGf29ztdxDXqEeYZB2P4cJUSoJjcboF2ILE8P5KH084UNuIVskRvtVkrxQXoaf+MUqF
	 YpmkqxYwaZXy/2aClOvBye9h6klQ3hSaKWvCVwSZEgIK8Ln/IiFI0FeiqrF++YCsKwjnf
	 HHDFTDnyJnBK/iI7UoYOpW4lr4n2VQpH9m7ecls2J2wcCD4KKrEjFXHzL0qb/z2FeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bHDL7/Le";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B6A606A685
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B6A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bHDL7/Le
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uSOh3789944
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=; b=igU4ctZMxJdNGXZ8
	m8VGFW7PYr3VGZla2QNidbyg586c63/3kCCZsWLDWPKdpmdIhC/xPPF184VRhqHm
	T827AK2phpVSiBGfOVQGboAoJg9tC+FQ+nzD3dG+AQQj7i34JvxSD+3hn26AUVa0
	pl55ajmxs6ykm07oSQHswpc2Mu0XlhAIuZ415HOGgsIBWin0IGjA+n/UwDjFnRIE
	tDn+DObNsASfetGkTy8FpUpju+xqaAkkW6LwE0ZPnlWL1LTeFWiyjdJ5hGXn/w2B
	/eOZgn3KqzJpa9dvoEE+ngLpG6PTSZyXZk3OMCYk51CexZK/P+IiidVccszsqZMM
	rEQPPw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa3bf1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:31:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18ce399f7so41217b3a.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967070; x=1797571870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=bHDL7/LeSTMAGNbMA2ax+b+32VFL4m+EmBzShUxc3eCeNViPbIbWkltnYoU8jv8Fqv
         asaOUhhMiVDRnxQ/mpAx169zQCpBbze/ocjkIjDuuqtg6R6TRlMzQ3I+QZrUosWv9Pr0
         AxkQRTibNNc/R1i5y81yktNqHq39NERfM0QfUDiWmM83fHXcYsTDtBwVZl0/0Uu6/Zmd
         IJ/o/na8XOwofqbc4uF6U8/M5XcIaPl0max3qL3AGWjCBcSH3ZSCIyJRBw1GhCDI8fMF
         u82tHe71jlqoNskHyfxMLHM+6xdEQZypIWJgVEOjr9yE+o/8DtWUEGUgsGiXZJPH7YgO
         OuzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967070; x=1797571870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=xAWD+/yTqNyDxs3sst2gkftyCh2cBvB78/IN0OvbydeLLiDsp1AixTo75MuomO8vj0
         N9hDKjn/z6C/BQrVamrHBADDZfGWa7JRUcUxVMrONUnTQ7zbU5iKIMnQBA+AgaPw5A0q
         Kl6TPhD8Wr2XNNwZvl7dNrvEDT1147u9keZnrHTL98CTlxMK2oVOdHCa2+H9aP9XBYh0
         xr8vZUIgvrEAQY97shO0/2BDey/MGork63Z/TDyIEyMlZEa9QLxX1P2VXLqP3pNN+Yq6
         iQFkzP1BlHtDAo3KnMD0G+uIlLky/+wwdlp6cZkDr/oMz8SQ8xE1K/8SNzeZCW26JKqX
         BSuA==
X-Forwarded-Encrypted: i=1; AL+hErGAMRzsz0KdCclKH2E6Aj3dWxJxdTijfPp7xiwm1ze4i3naIRFIYSJxrl5e2hgnTRe00Vjl4BVP7hY2EhcqXdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMnyd+2x9QFtFKRcdm1X+8MoK61fFmEeAdzzId+6s25pWq5RYe
	4pYtygEFNVCaJypR95O2XEyjUNsZUMm+tv5F5xkh3MdoCJsWZUQKjwj/wR9YcZkicqN9uQaV0z1
	waHZD/TRXj5L6Am1OvIxnpDC9iWAlrFVXYfLo88QGUcQd090gN/JjxgKd/ct2cRdHUTdg52k=
X-Gm-Gg: AZFdTZfzq4/IuAKfS+PU7g2wEv/Kbwba2jhe1weaks+QS+3j47rrW7b9N3Vqh7oKKwS
	jhpu7tdURVbSlHrktE6IEUrdYsClQb9cPa/y1QBPv83t/9jMCzzSGT3zy62POb14giQop5gV0MX
	+zI9EaJFa6Axa6uSHtknttHrPNPulGoDUp41uIoRgsLCB94kq60dc/RbRt7xeetad3T8eHpGFnV
	TSlVqKDN4wMed7DCFPsCRPY+w9MOsCAvQhGJCfjpiNVdg+CV9LxARXe6rgyqOcySFMRD+Uh41P6
	lbgHDgzR2w1WA4BY2u8aB5BgkZIP9fMzHL0K+fjfRD4luYZvxxr6SAmtJF8SMig8jc28mTY6S8V
	5mH0fIHRohbtyOM8geqVeFv0yJdMtfRjOUQM8oGIM9zTuzjGWNIhAK1bdj430/+pEqrxjq4+yK3
	Xclhgep5oLpUuyD/26pwkO
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27583305ad.4.1796967069769;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27582685ad.4.1796967069138;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:08 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:04 -0800
Subject: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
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
Message-Id: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX5A8A+JggpMoF
 7Ukpu9eut3ShOcxtQankwDKCH7TWkYeDn8moJKPhZHCnP6Tv3NZOJ3EHt9WB6AiJr0kSXGFu7/v
 3whvqqdrZFIOYphyEqcMjNwQvLhX/hiVvAro5CtcZfdD3Q8FuhGz1ov+hy6bFlKMXc2Ed7OoRIm
 bEqmHV8COTiKgXSX0x+zO0EMMd0KkxUyw5RjwKr9D5jgd1UkcR2he4BfUdUUhbKKzEfJ4lq0Kzz
 6kjwVKCSe1pvA/0ukBfNij4FNeFOgoHhfOgjbMaF9BK+By9dwgQyYXNeNTtAKjxfpgjhigFZD/a
 8wGiUCSwW3Anhjxas5byhvtSn6v8H627VFP016f5jfB2tkjt6VQQRLh09Mdi/JbW1h2jDaNX6u8
 W/HJbgJBuqqsti5p43GsBRkpXB1B6/Vkwb0ZDnz+1cpM0EV27PBpQ51Ar7uJwRa617Wzl5F2g8P
 RZCLriBOZdL94WxNcuA==
X-Proofpoint-ORIG-GUID: OfXeVCaG5BKGs1P-69WLnFH1S4UhsyJb
X-Proofpoint-GUID: OfXeVCaG5BKGs1P-69WLnFH1S4UhsyJb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/GTQ4hjCYok5
 qRrqD1DzmbhlaNhZgD1QCH8W/X9SotI5OePdCl4pwKssYIOs9jlS7pj8t8ulhh5Vyp/eE/zR5Si
 pmJRNEG/kL7hn3g6/4Y1oEvrn1YJ9Kw=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1b8a9e cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=YfAk4-xtS184V-HfxSMA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110021

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
btusb controllers, to avoid the same issue on other Intel btusb
controllers.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
Reported-by: Marton Toth <marton@martontoth.dev>
Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
Reported-by: Jens <kessmeier@t-online.de>
Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@t-online.de/
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..0e4c42904f88 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf,
 		err = btintel_configure_setup(hdev, btusb_driver.name);
 		if (err)
 			goto err_kill_tx_urbs;
 
 		/* Transport specific configuration */
 		hdev->send = btusb_send_frame_intel;
 		hdev->reset = btusb_intel_reset;
 
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 		if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
 			btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SUPPORT);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
 			btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);

-- 
2.34.1

