Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435719;
	b=tA7Fpyr+qo/ilCscZ5myTZre7wCn2DUiVDmfKN/jJ71e4YDPMEa8R5a59tTmnafIR4CT
	 UyGrdD4IbjJQ+G7fCu2//bxFd4MaRSBjmrss7zEHad0J7Bu+wYuNEZgbskf7dgISnIm33
	 pPAfBe/Mgg9bZLb1fUzJ5lHK4J2qOnl+IcdqtePI4woUV4MAadhrFMkyh+2JZq8ZN95k/
	 yLxiZ/4mi36r0vUmk2yMjdil+rlzMldnNJ0eUCw7F4ER4v+MIV37UjHJVHBWOtjO6JETx
	 kiaS1axAB6yU1X2yBNCRzV/PswsApi0A0Stc0hfq66ulqIkqke0MTGNC8TeS7v5MNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6gxqFR1WrSSxb2v3JyfjkIfB2x5OhAzAFt/IxyN/5+w=;
	b=Qy20mpBxqok7C2MGmUBp4wNSyQYBIqlbc9JNpxW/Wtexc88LUyL77NodjNqc6I49UhzO
	 hGNOOnrWQBol+ktrxWI6ksPIkytui4QnrPjc9ARu6MOQHyEA9hVl5mAkWU+D+ZO59hVsv
	 fdclH1LsXa2A7/nlWNou8nFrSfKDGMQEatorEWmhZ3X3n2u+xI6DPEZGxDsgxbjP8tBuQ
	 qs1bXAszLX/FHMzPNYEOYpSxIjVKxEg6tPC5jPeeF5ZMD1yiw7rgxc1HW9TchDHUkI/MD
	 1Pe5NAjm47gb/gCI5okMjiKl5Pw3cDfyJo9OgruhzbqxtB8xnugemjEC6NoOtTXnIGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hq4wf2w9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nt62zMoV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9274D606A683
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9274D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hq4wf2w9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nt62zMoV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p2hK041932
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gxqFR1WrSSxb2v3JyfjkIfB2x5OhAzAFt/IxyN/5+w=; b=hq4wf2w94H7kczuu
	gMdfakFYTlTjD43Y5fPHbHNTRpP0WMIjVhTmos+pqU0Wy1hPhYsqmX6RzXCTS0HW
	TZAc4DwMv75fu21Ro+0xsOxbKc1mdXItHvGoE+fsrzf0oynun4UODZkBYhARQqdj
	ZBG117YnQnJrX3Ykeaj/q0bHRoayjOqEKK3EeM5yPQp972dpue5tADnFv0I6RZmb
	O9Ctxs03aIEuS9lRL94C7qERH5XMJi1fRmzf6lv1sO1JeRZH/BnoeTl+BlWz5qae
	ksqPSAFJgHnA8Dof2lOcSaQhzKxuw7gTMemckjSNEC8D48SwwFGuquUigViZrjbh
	y0CCjw==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjuvss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 05:28:32 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-864da3bbac9so772176a34.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 21:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798435711; x=1799040511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gxqFR1WrSSxb2v3JyfjkIfB2x5OhAzAFt/IxyN/5+w=;
        b=Nt62zMoVTPheWs+SEpEM+tWJiQ3W2OpCAl3qTKhZlDZ4UmeYAl+NmJ9+Yhg540bfn7
         FuxbWzJ2sNN7QL9m8FLflK4gNk+jFgHQlLuGmcCvabzWilgwLGOIjB+5xeb0PpT7PTIg
         Tj6/vpMIR/4h/BmpIERDgh/HMZuG58XfmusXQ46xmN5+E/0DPcoMvWDF5QZjkt3WFnvW
         +GDrEiD+P9IA3oVMJqVAb/o5CbYhArXouQfakKwMtXO1pxEuPrYvlQjjwueJrBjJRC2b
         S5AZoqrQPFw3Nf5JW4U1PTnNIHLZop7NrdJ1+5FtI9tkxDnrswPAwcqvFlrydskvZz78
         y/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435711; x=1799040511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gxqFR1WrSSxb2v3JyfjkIfB2x5OhAzAFt/IxyN/5+w=;
        b=t6sT7G1j//EFLGxFiyQ+8bwDOdrL7lPa1urwlXt6zMsi3UVJ7IKuTFo88WFV/xa523
         7fjqYv/1o2eLT1BOmB5obKSsQSilk9m7mJAQaRIDcqrjhYzcOYtHXB/woXLLEgdh+h8A
         9+OYblUSydrp+5gay9fub2meKN3HfenkiucydeQN0AtXgyHdx45E806H1nVx1T7KbpuI
         jcGrCSb++i2WlE+1yD3VCNM9wkYrUDBFao8wr9L/T81pCIE4mnmHfAZuKWK+jpDWjCCH
         q81DkA4KwewI/roy0fBi5tQYuPpccwumcqXpBRT9eS+jJLSP/F0u3FbBWxeY/YbeERAY
         7PYw==
X-Forwarded-Encrypted: i=1; AL+hErF1fnrbf2NbJeoqHOTkTGkiOX3XwEdFQed59Cdynf7rFXUX6tx93fYKtRTKZg0UY+oV2vrj6thUxeVKiwkfk0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3n8OPrD4JlrRfN/iS8/4AEa599jxRlmp8Q6IG9JHH1LZWZk5R
	p0KwfuulvEuV0yqP3LhcbrEyVDd3XebMBxo7f/iJWAzkRiU5c1p5bhKyF5R5hxbRnpVjUSnrXVu
	5md+CwkzW/kzdAfnVNWIXwHfHIScW/kAi0Vqx47P3EE2IWGIm5HtPDgvFgcUxnMFERNgY88o=
X-Gm-Gg: AZFdTZcy7V1wUWCLwmQud7X8CBMke+1j3UY/0sEsjgnZ/CeEvqKyV7ZZoi6ys+yEsZ9
	zXF1n+GqYnv56dKVLoI9VluiCzCfVlbI0qwJeoaqaZKOM2fL9h3RdvsAeyzA7WYzIEg1/h4YlKr
	GeVeBeyoaBr0hT3GT7+WTCTxgCXPgwMeptbxbvx4VbCcxfFq0mpY956Fts68T4Jcg6IAH+1JQVy
	5s0c9fYEwiv7YopKAuMd8syXuZGo1errpYjV4Jf5JXPRM3vlFIbNhua0ORn/HMAkNxyobouDNIk
	K4PUsm8sLXBgCQ9ytXBezvWLIE+w/J+tvd6GGCSRM+0A+oKHwkiqA/1zNe32xNcZf7LLYVDM3KL
	qjpH0njOOrG2mLm7QuIAphMNXRBwbjTU38sqTnzfZmavZUeu0+Yg2KgaXWHimw0RT9wPq9/iFl7
	4vjk6qrWjGxQmVeMgfRZNjD0y2xyn1Xuk=
X-Received: by 2002:a05:6820:7617:b0:71a:ed80:f0 with SMTP id 006d021491bc7-73ac3a36f8cmr17696620eaf.2.1798435710870;
        Sun, 27 Dec 2026 21:28:30 -0800 (PST)
X-Received: by 2002:a05:6820:7617:b0:71a:ed80:f0 with SMTP id 006d021491bc7-73ac3a36f8cmr17696598eaf.2.1798435710022;
        Sun, 27 Dec 2026 21:28:30 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm20971747eaf.3.2026.12.27.21.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:28:29 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 21:28:19 -0800
Subject: [PATCH 1/2] Bluetooth: btusb_qcom: Implement and apply
 driver-local devcoredump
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261227-btusb_memdump-v1-1-52cb5329ed32@oss.qualcomm.com>
References: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
In-Reply-To: <20261227-btusb_memdump-v1-0-52cb5329ed32@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX70hqdAa3ifcT
 qQYdj3LAvxsFeqwdk67N56GPQkt7r8hFGUkuLSucxhrUrbR/wwQwVhv07VV1wPxMUtWmsn03Rqq
 asnt8FsCY9Cq54sGpXnxFPBcCFXzi6U=
X-Proofpoint-ORIG-GUID: 2wOuJKLVRwByxhwQgDvOCwnoSx3D5-XH
X-Proofpoint-GUID: 2wOuJKLVRwByxhwQgDvOCwnoSx3D5-XH
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b31f380 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jwiKhqi3YX0Lj4_4GCcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfXyqgzLREAQDVj
 mGySN4CKP+wOik1scYQRXoRihdI/pQ/EvkG18Vn+AFldut1Y/CkceuDWb6KK9E4OmdiKt98wHqU
 GRBm01Z7/mgs5gUcShaRp7LxuwNA0E1b9c/lUtxOMkFknzn4WzhsYMfqVZ3HMPdyleYPMvyVY4L
 UTB+hjVJM9Z3CWXnBIX/F7vwJBmSxCLrqmT8vjOinLlXuZsBbUUAtBKaUFr+DVsXhj9N6eX5KQ9
 aOeadryjeoms1R3U7qF0QxEf1OQnoVontqHoUTGLreY/LZ8anTJT+9RM9GzbhfruxH/BrxKyeGd
 D4dZOuQxYVAJO82kxNHh4+1SQb+frNWu82GKGSAUnTAMkZdRdPD5inmxgTUlghaM7R5IE/1ytkK
 vbRpmlNqw7CLfb4WZpqdjEmlbKKjHr+Ig3PoaubY22siWOMJKRF1v68zwGcrhX2yOeb8jh0x9XC
 Ye3XVNWLEGwsVkI4R0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020

For devcoredump, btusb_qcom handles it in process context, in the work
function hci_rx_work(), after it enters the stack, but the current HCI
devcoredump API hci_devcd_*() was designed for handling it in atomic
context before it enters the stack, so the API does not fit btusb_qcom
well:

- dmp_hdr() is called asynchronously by the dump_rx work function
  hci_devcd_rx() instead of hci_devcd_init(), which may produce an
  unexpected header, e.g. when dmp_hdr() reads a heap buffer whose
  content changes between hci_devcd_init() and hci_devcd_rx().

  As a result, btusb_qcom has to add an extra unwanted static file
  header.

- The work function hci_rx_work() is serialized with hci_devcd_rx() by
  the ordered hdev->workqueue. The former parses memdump segments and
  queues their payload to hdev->dump.dump_q via hci_devcd_append(), but
  the latter cannot collect them until the former drains hdev->rx_q and
  returns. The former cannot wait for the latter either, since that
  would deadlock.

  As a result, this division of work may starve hci_devcd_rx(), besides
  adding queueing, dequeueing, and scheduling overhead.

- hci_devcd_dump() sends a copy of the devcoredump to the monitor
  channel as a single diagnostic packet.

  As a result:

  1) The devcoredump monitor log is truncated, since the tool btmon
     accepts at most 1490 bytes of payload for a diagnostic packet,
     which is usually smaller than the devcoredump.

  2) The devcoredump monitor log is duplicated for btusb_qcom, since
     each memdump HCI frame is already sent to the monitor channel as
     it enters the stack.

- hci_devcd_register() fixes the devcoredump timeout at 10 seconds,
  which does not suit various controller types.

- The API is asynchronous: it returns success once a request is queued,
  regardless of whether the work function hci_devcd_rx() successfully
  handles the request, so its success return value may be a false
  positive. For example, hci_devcd_init() returns 0 even if
  hci_devcd_rx() fails to vmalloc() the devcoredump buffer, and
  hci_devcd_append() returns 0 even after hci_devcd_abort().

  As a result, btusb_qcom has to track the first error itself as far as
  possible with extra variables such as md_submit_err.

Fix by implementing a simple synchronous driver-local devcoredump
qhci_devcd_*() and applying it to btusb_qcom.

When merging the file header into the 512-byte first memdump header,
remove some non-essential info to avoid running out of room.

To focus on fixing the issues above, leave the redundant code, such as
md_submit_err, for a subsequent cleanup patch.

Fixes: 3669487308f8 ("Bluetooth: btusb: Add support for Qualcomm multi-subsystem QCC2072")
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_qcom.c | 357 +++++++++++++++++++++++++++++++++--------
 1 file changed, 287 insertions(+), 70 deletions(-)

diff --git a/drivers/bluetooth/btusb_qcom.c b/drivers/bluetooth/btusb_qcom.c
index cc4cfcde2afa..18c20e5a3cb1 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -14,23 +14,25 @@
  *   CCE   - Command Complete Event
  *   CSE   - Command Status Event
  *
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/args.h>
 #include <linux/bitfield.h>
+#include <linux/devcoredump.h>
 #include <linux/firmware.h>
 #include <linux/gpio/consumer.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/sizes.h>
 #include <linux/unaligned.h>
 #include <linux/usb.h>
+#include <linux/vmalloc.h>
 
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/coredump.h>
 #include <net/bluetooth/hci_core.h>
 
 #include "btusb_qcom.h"
 
 /*
@@ -637,16 +639,42 @@ static inline int qmd_subsys_to_bit(int qhci_subsys)
 	       QBT_MISC_MEMDUMP_BT : qhci_subsys;
 }
 
 static inline unsigned long qmd_subsys_to_flag(int qhci_subsys)
 {
 	return BIT(qmd_subsys_to_bit(qhci_subsys));
 }
 
+typedef int (*qhci_dmp_hdr_t)(struct hci_dev *hdev, char *buff, size_t size);
+
+/*
+ * struct qhci_devcd - driver-local HCI devcoredump
+ * @lock: protects @state, @buf, @size and @len
+ * @state: current devcoredump state
+ * @buf: buffer vmalloc'ed to save the dump
+ * @size: the buffer size
+ * @len: length of the dump appended so far
+ * @timeout: timeout in jiffies for the whole dump
+ * @timeout_work: the delayed timeout work
+ * @xport_hdr: callback for transport-specific dump header info
+ * @notify: callback for state notification
+ */
+struct qhci_devcd {
+	struct mutex lock;
+	enum devcoredump_state state;
+	void *buf;
+	u32 size;
+	u32 len;
+	unsigned long timeout;
+	struct delayed_work timeout_work;
+	qhci_dmp_hdr_t xport_hdr;
+	notify_change_t notify;
+};
+
 /*
  * struct btqcom_memdump - collect memdump from a QHCI subsys
  * @size: total memdump size to collect
  * @subsys: QHCI subsys this memdump belongs to
  * @seqno: next expected sequence number
  * @from: which channel this memdump comes from, marked by hci_skb_pkt_type()
  * @submit_size: bytes submitted to HCI devcoredump for the subsys
  */
@@ -677,16 +705,17 @@ struct btqcom_memdump {
  * @work_flags: flags made from QBT_WORK_* bits defined above
  * @dwork: delayed work to handle @work_flags
  * @md_ready: memdump functionality is ready
  * @md_state: devcoredump state as notified by the HCI devcoredump core
  * @md_submit_err: first error submitting to HCI devcoredump, 0 if none
  * @md_submit_size: total bytes submitted to HCI devcoredump, headers included
  * @md_pending_flags: QMD_FLAG_PENDING_* flags tracking per-subsystem memdump
  * @md: per-subsystem memdump collection track
+ * @devcd: driver-local HCI devcoredump
  * @req_mutex: serializes sync requesters
  * @req_wait_q: wait queue for the requester
  * @req_spinlock: protects @req_state, @req, and @*req
  * @req_state: request state, see enum qhci_req_state
  * @req: the in-flight request, valid while @req_state is QHCI_REQ_PEND
  * @subsys: per-subsystem info for MSUBSYS chips
  */
 struct btqcom_data {
@@ -712,16 +741,17 @@ struct btqcom_data {
 	struct delayed_work	dwork;
 
 	bool md_ready;
 	enum devcoredump_state md_state;
 	int md_submit_err;
 	u32 md_submit_size;
 	unsigned long md_pending_flags;
 	struct btqcom_memdump md;
+	struct qhci_devcd devcd;
 
 	struct mutex		req_mutex;
 	wait_queue_head_t	req_wait_q;
 	spinlock_t		req_spinlock;
 	int			req_state;
 	struct qhci_req		*req;
 
 	struct qbtc_subsys_data subsys[QBTC_SUBSYS_MAX];
@@ -794,51 +824,241 @@ static const char *qhci_pkt_type_name(u8 pkt_type)
 		break;
 	default:
 		break;
 	}
 
 	return pkt_type_name;
 }
 
-static void btusb_qcom_reset_sync(struct hci_dev *hdev);
+static void btqcom_reset_async(struct hci_dev *hdev, unsigned int delay_ms);
+
+/*
+ * ============================================================================
+ * Driver-local HCI devcoredump
+ * ============================================================================
+ */
+
+/*
+ * Fires only if the BTC stopped sending anything partway through a
+ * memdump cycle, which should never happen, so it doesn't race with
+ * the work function hci_rx_work(). The registered notify() resets the
+ * BTC as the last resort.
+ */
+static void qhci_devcd_timeout(struct work_struct *work)
+{
+	struct btqcom_data *qbt_data;
+	struct qhci_devcd *qcd;
+	struct hci_dev *hdev;
+
+	qcd = container_of(to_delayed_work(work), struct qhci_devcd,
+			   timeout_work);
+	qbt_data = container_of(qcd, struct btqcom_data, devcd);
+	hdev = qbt_data->hdev;
+
+	guard(mutex)(&qcd->lock);
+
+	if (qcd->state != HCI_DEVCOREDUMP_ACTIVE)
+		return;
+
+	qcd->state = HCI_DEVCOREDUMP_TIMEOUT;
+	bt_dev_err(hdev, "QHCI devcoredump timeout at %u/%u bytes",
+		   qcd->len, qcd->size);
+
+	vfree(qcd->buf);
+	qcd->buf = NULL;
+	qcd->size = 0;
+	qcd->len = 0;
+
+	if (qcd->notify)
+		qcd->notify(hdev, qcd->state);
+}
+
+static int qhci_devcd_register(struct hci_dev *hdev, coredump_t coredump,
+			       qhci_dmp_hdr_t xport_hdr, notify_change_t notify,
+			       unsigned int timeout_ms)
+{
+	struct btqcom_data *qbt_data = hci_get_priv(hdev);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
+
+	mutex_init(&qcd->lock);
+	qcd->xport_hdr = xport_hdr;
+	qcd->notify = notify;
+	qcd->timeout = msecs_to_jiffies(timeout_ms);
+	INIT_DELAYED_WORK(&qcd->timeout_work, qhci_devcd_timeout);
+	hdev->dump.coredump = coredump;
+
+	return 0;
+}
+
+/*
+ * qhci_devcd_init - start the driver -> QHCI devcoredump memdump handling
+ * @hdev: the HCI device
+ * @dump_size: the dump size, perhaps estimated by the caller
+ *
+ * Ignore host-side errors such as -ENOMEM and -EOPNOTSUPP so as not to
+ * break the BTC -> driver memdump handling.
+ *
+ * Return: 0 on success, -EBUSY if already started.
+ */
+static int qhci_devcd_init(struct hci_dev *hdev, u32 dump_size)
+{
+	struct btqcom_data *qbt_data = hci_get_priv(hdev);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
+	int res = -EOPNOTSUPP;
+
+	guard(mutex)(&qcd->lock);
+
+	if (WARN_ON(qcd->state == HCI_DEVCOREDUMP_ACTIVE))
+		return -EBUSY;
+
+	if (IS_ENABLED(CONFIG_DEV_COREDUMP)) {
+		qcd->buf = vmalloc(dump_size);
+		res = qcd->buf ? 0 : -ENOMEM;
+	}
+
+	qcd->size = dump_size;
+	qcd->len = 0;
+	qcd->state = HCI_DEVCOREDUMP_ACTIVE;
+	if (res)
+		bt_dev_info(hdev, "QHCI devcoredump will discard (%pe)",
+			    ERR_PTR(res));
+	else
+		bt_dev_dbg(hdev, "QHCI devcoredump will save");
+
+	schedule_delayed_work(&qcd->timeout_work, qcd->timeout);
+
+	if (qcd->notify)
+		qcd->notify(hdev, qcd->state);
+
+	return 0;
+}
+
+/* always consumes @skb */
+static int qhci_devcd_append(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	struct btqcom_data *qbt_data = hci_get_priv(hdev);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
+	int ret = 0;
+
+	mutex_lock(&qcd->lock);
+
+	if (qcd->state != HCI_DEVCOREDUMP_ACTIVE) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
+	if (skb->len > qcd->size - qcd->len) {
+		ret = -EMSGSIZE;
+		/*
+		 * Log here for the first append failure: callers normally
+		 * call qhci_devcd_abort() after it.
+		 */
+		bt_dev_err(hdev,
+			   "QHCI devcoredump append %u bytes failed at %u/%u bytes",
+			   skb->len, qcd->len, qcd->size);
+		goto out_unlock;
+	}
+
+	if (qcd->buf)
+		memcpy(qcd->buf + qcd->len, skb->data, skb->len);
+	qcd->len += skb->len;
+
+out_unlock:
+	mutex_unlock(&qcd->lock);
+	kfree_skb(skb);
+	return ret;
+}
+
+static int qhci_devcd_abort(struct hci_dev *hdev)
+{
+	struct btqcom_data *qbt_data = hci_get_priv(hdev);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
+
+	cancel_delayed_work_sync(&qcd->timeout_work);
+	guard(mutex)(&qcd->lock);
+
+	if (qcd->state != HCI_DEVCOREDUMP_ACTIVE)
+		return -EINVAL;
+
+	qcd->state = HCI_DEVCOREDUMP_ABORT;
+	bt_dev_err(hdev, "QHCI devcoredump abort at %u/%u bytes",
+		   qcd->len, qcd->size);
+
+	vfree(qcd->buf);
+	qcd->buf = NULL;
+	qcd->size = 0;
+	qcd->len = 0;
+
+	if (qcd->notify)
+		qcd->notify(hdev, qcd->state);
+
+	return 0;
+}
+
+static int qhci_devcd_complete(struct hci_dev *hdev)
+{
+	struct btqcom_data *qbt_data = hci_get_priv(hdev);
+	struct qhci_devcd *qcd = &qbt_data->devcd;
+
+	cancel_delayed_work_sync(&qcd->timeout_work);
+	guard(mutex)(&qcd->lock);
+
+	if (qcd->state != HCI_DEVCOREDUMP_ACTIVE)
+		return -EINVAL;
+
+	qcd->state = HCI_DEVCOREDUMP_DONE;
+	bt_dev_info(hdev, "QHCI devcoredump %s %u bytes",
+		    qcd->buf ? "saved" : "discarded", qcd->len);
+
+	if (qcd->buf) {
+		/* dev_coredumpv() will vfree(qcd->buf) */
+		dev_coredumpv(&hdev->dev, qcd->buf, qcd->len, GFP_KERNEL);
+		qcd->buf = NULL;
+	}
+	qcd->size = 0;
+	qcd->len = 0;
+
+	if (qcd->notify)
+		qcd->notify(hdev, qcd->state);
+
+	return 0;
+}
 
 /*
  * ============================================================================
  * Multi-subsys memdump design
  * ============================================================================
  */
 
 /*
  * Design compatible with BT-only BTC as well:
  *
  * Abbreviations: SS - Subsystem, MD - Memdump, HDR - Header
  *
- * +--------------+-------------+---------+     +-------------+---------+
- * | file HDR     | SS_A MD HDR | SS_A    | ... | SS_N MD HDR | SS_N    |
- * | 512B         | 512B        | MD data |     | 512B        | MD data |
- * | by dmp_hdr() | appended as |         |     | appended as |         |
- * |              | MD data     |         |     | MD data     |         |
- * +--------------+-------------+---------+     +-------------+---------+
+ * +-------------+---------+     +-------------+---------+
+ * | SS_A MD HDR | SS_A    | ... | SS_N MD HDR | SS_N    |
+ * | 512B        | MD data |     | 512B        | MD data |
+ * +-------------+---------+     +-------------+---------+
  *
  * 1) All SS MDs are collected into a SINGLE file.
- * 2) Each SS_X MD HDR records the size of its own MD data.
- * 3) On the 1st segment of the 1st SS: call hci_devcd_init() with
+ * 2) Each SS_X MD HDR records the size of its own MD data, and the
+ *    1st SS's MD HDR also carries generic and transport-specific info.
+ * 3) On the 1st segment of the 1st SS: call qhci_devcd_init() with
  *    dump_size — for a BT-only BTC, a 512B MD HDR plus the size carried
  *    in the segment itself; for a multi-subsys BTC, the sum of (a 512B
- *    MD HDR plus the max MD data size) over every SS. The file HDR is
- *    not counted, since the HCI devcoredump adds it on top of dump_size.
- * 4) On the 1st segment of every SS: call hci_devcd_append() to append
- *    its 512B MD HDR as ordinary MD data.
- * 5) On the last segment of a SS: call hci_devcd_complete() only if
- *    no other SS's MD is still pending.
+ *    MD HDR plus the max MD data size) over every SS.
+ * 4) On the 1st segment of every SS: call qhci_devcd_append() to append
+ *    its 512B MD HDR.
+ * 5) On the last segment of a SS: call qhci_devcd_complete() only if
+ *    no other SS MD is pending.
  * 6) On the hardware error event (either PERI or BT), which always
  *    comes after all MDs have been reported by the BTC: call
- *    hci_devcd_complete() there if it has not been called yet, since a
- *    SS's MD is optional.
+ *    qhci_devcd_complete() there if any SS MD is pending, since a SS MD
+ *    is optional.
  */
 
 static const u32 btqcom_memdump_maxsize[] = {
 	[QHCI_SUBSYS_PERI]	= SZ_256K,
 	[QHCI_SUBSYS_BT]	= SZ_1M,
 	[QHCI_SUBSYS_UWB]	= 0,
 	[QHCI_SUBSYS_TMEL]	= SZ_256K,
 	[QHCI_SUBSYS_INVALID]	= SZ_1M,
@@ -894,17 +1114,16 @@ static void btqcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
 	struct qhci_btc_ver *btc_ver;
 	const char *build_info;
 	u16 board_id;
 	int len = 0;
 
 	if (!avail_room)
 		return;
 
-	len += scnprintf(buf + len, sizeof(buf) - len, "Header Type: memdump\n");
 	len += scnprintf(buf + len, sizeof(buf) - len, "Header Size: %d\n",
 			 HCI_DEVCD_HDR_SIZE_MAX);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Memdump Size: %u\n",
 			 md->size);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Channel: %s\n",
 			 qhci_pkt_type_name(md->from));
 	len += scnprintf(buf + len, sizeof(buf) - len, "Owner: %s\n",
 			 qhci_subsys_name(md->subsys));
@@ -948,74 +1167,67 @@ static void btqcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
 			buf[len - 2] = ' ';
 		buf[len - 1] = '\n';
 	}
 
 	skb_put_data(skb, buf, len);
 }
 
 /*
- * btusb_qcom_memdump_hdr - build the 512B file header
+ * btusb_qcom_memdump_hdr - build the 512B external header
  * @hdev: the HCI device
  * @skb: the skb to build the header into
- *
- * Implements the dmp_hdr_t for hci_devcd_register().
  */
 static void btusb_qcom_memdump_hdr(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct btusb_qcom *xport_data = btusb_qcom_xport_data(hdev);
+	int end_marker_len = sizeof(HCI_DEVCD_HDR_END_MARKER) - 1;
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	char buf[HCI_DEVCD_HDR_SIZE_MAX];
 	const char *vendor = "Qualcomm";
 	int avail_room;
 	int len = 0;
 
-	avail_room = btqcom_memdump_hdr_room(skb);
-	if (!avail_room)
-		return;
+	/*
+	 * compatible with the HCI devcoredump which appends '\0'.
+	 * Only qhci_devcd_complete() creates the devcoredump.
+	 */
+	len += scnprintf(buf + len, sizeof(buf) - len,
+			 "Bluetooth devcoredump\nState: %d\n",
+			 HCI_DEVCOREDUMP_DONE);
+	len += 1;
 
-	len += scnprintf(buf + len, sizeof(buf) - len, "Header Type: file\n");
-	len += scnprintf(buf + len, sizeof(buf) - len, "Header Size: %d\n",
-			 HCI_DEVCD_HDR_SIZE_MAX);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Driver: %s\n",
 			 qbt_data->drv_name);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Vendor: %s\n", vendor);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Controller Name: %s\n",
 			 qbt_data->btc_name);
 	len += scnprintf(buf + len, sizeof(buf) - len, "Controller Category: %s\n",
 			 qbtc_category_name(qbt_data->category));
 
-	if (qbt_data->category == QBTC_CAT_MSUBSYS) {
-		if (qbt_data->flags & QBT_FLAG_HAS_TMEL)
-			len += scnprintf(buf + len, sizeof(buf) - len,
-					 "Controller Subsys: PERI, TME-L\n");
-		else
-			len += scnprintf(buf + len, sizeof(buf) - len,
-					 "Controller Subsys: PERI\n");
-	}
 	len += scnprintf(buf + len, sizeof(buf) - len, "VID: 0x%04x\n",
 			 xport_data->idVendor);
 	len += scnprintf(buf + len, sizeof(buf) - len, "PID: 0x%04x\n",
 			 xport_data->idProduct);
 
-	if (len > avail_room)
-		bt_dev_warn(hdev, "dump header truncated (%d -> %d bytes)",
-			    len, avail_room);
+	skb_put_data(skb, buf, len);
 
-	memset(buf + len, 'P', sizeof(buf) - len);
+	btqcom_memdump_hdr(hdev, skb);
 
 	/*
 	 * Deliberately overfill to skb's full 512 bytes, then leverage
 	 * btqcom_memdump_hdr_room() to trim it back to the expected boundary.
 	 */
-	skb_put_data(skb, buf, HCI_DEVCD_HDR_SIZE_MAX - skb->len);
+	avail_room = HCI_DEVCD_HDR_SIZE_MAX - skb->len;
+	memset(skb_put(skb, avail_room), 'P', avail_room);
 	btqcom_memdump_hdr_room(skb);
+	skb_put_data(skb, HCI_DEVCD_HDR_END_MARKER, end_marker_len);
 }
 
-/* Used as the notify_change_t callback for hci_devcd_register(). */
+/* Used as the notify_change_t callback for qhci_devcd_register(). */
 static void btusb_qcom_notify_memdump(struct hci_dev *hdev, int state)
 {
 	struct btusb_qcom *xport_data = btusb_qcom_xport_data(hdev);
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 	enum devcoredump_state old_state;
 
 	old_state = qbt_data->md_state;
 
@@ -1046,29 +1258,29 @@ static void btusb_qcom_notify_memdump(struct hci_dev *hdev, int state)
 		usb_autopm_put_interface_no_suspend(xport_data->intf);
 		bt_dev_dbg(hdev, "memdump notify: put autopm refcount");
 		break;
 	}
 
 	qbt_data->md_state = state;
 
 	if (state == HCI_DEVCOREDUMP_TIMEOUT)
-		btusb_qcom_reset_sync(hdev);
+		btqcom_reset_async(hdev, 0);
 }
 
 /* handle received memdump frame here */
 
 static inline void btqcom_reset_memdump(struct btqcom_memdump *md)
 {
 	memset(md, 0x00, sizeof(*md));
 	md->subsys  = QHCI_SUBSYS_INVALID;
 }
 
 /*
- * btqcom_submit_memdump - submit one memdump segment to HCI devcoredump
+ * btqcom_submit_memdump - submit one memdump segment to QHCI devcoredump
  * @hdev: the HCI device the memdump comes from
  * @skb: the memdump segment payload
  *
  * See the "Multi-subsys memdump design" block above for the overall scheme
  * this implements.
  *
  * Return: 0 on success,
  *	1 if the memdump ended normally,
@@ -1113,61 +1325,61 @@ static int btqcom_submit_memdump(struct hci_dev *hdev, struct sk_buff *skb)
 		}
 
 		bt_dev_info(hdev, "%s memdump incoming: %u bytes",
 			    qhci_subsys_name(md->subsys), md->size);
 		bt_dev_dbg(hdev, "md_pending_flags: 0x%lx",
 			   qbt_data->md_pending_flags);
 
 		if (is_first_subsys) {
-			ret = hci_devcd_init(hdev, dump_size);
+			ret = qhci_devcd_init(hdev, dump_size);
 			if (ret) {
 				kfree_skb(skb);
 				bt_dev_err(hdev, "init memdump failed: %pe",
 					   ERR_PTR(ret));
 				return ret;
 			}
-			qbt_data->md_submit_size += HCI_DEVCD_HDR_SIZE_MAX;
-			bt_dev_info(hdev, "file header: %u bytes",
-				    HCI_DEVCD_HDR_SIZE_MAX);
 		}
 
 		if (!qbt_data->md_submit_err) {
 			struct sk_buff *hdr_skb;
 
 			hdr_skb = alloc_skb(HCI_DEVCD_HDR_SIZE_MAX, GFP_KERNEL);
 			if (hdr_skb) {
-				btqcom_memdump_hdr(hdev, hdr_skb);
+				if (is_first_subsys)
+					btusb_qcom_memdump_hdr(hdev, hdr_skb);
+				else
+					btqcom_memdump_hdr(hdev, hdr_skb);
 				if (hdr_skb->len < HCI_DEVCD_HDR_SIZE_MAX)
 					skb_put_zero(hdr_skb,
 						     HCI_DEVCD_HDR_SIZE_MAX - hdr_skb->len);
-				ret = hci_devcd_append(hdev, hdr_skb);
+				ret = qhci_devcd_append(hdev, hdr_skb);
 			} else {
 				ret = -ENOMEM;
 			}
 			if (ret) {
-				hci_devcd_abort(hdev);
+				qhci_devcd_abort(hdev);
 				kfree_skb(skb);
 				bt_dev_err(hdev, "append memdump header failed: %pe",
 					   ERR_PTR(ret));
 				return ret;
 			}
 			qbt_data->md_submit_size += HCI_DEVCD_HDR_SIZE_MAX;
 			bt_dev_info(hdev, "%s memdump header appended: %u bytes",
 				    qhci_subsys_name(md->subsys), HCI_DEVCD_HDR_SIZE_MAX);
 		}
 	}
 
 	ret = qbt_data->md_submit_err;
 	if (ret) {
 		kfree_skb(skb);
 	} else {
-		ret = hci_devcd_append(hdev, skb);
+		ret = qhci_devcd_append(hdev, skb);
 		if (unlikely(ret)) {
-			hci_devcd_abort(hdev);
+			qhci_devcd_abort(hdev);
 			bt_dev_err(hdev, "append memdump failed: %pe", ERR_PTR(ret));
 		} else {
 			md->submit_size += seg_len;
 			qbt_data->md_submit_size += seg_len;
 		}
 	}
 
 	if (md->seqno != QHCI_MEMDUMP_SEQ_LAST)
@@ -1190,19 +1402,19 @@ static int btqcom_submit_memdump(struct hci_dev *hdev, struct sk_buff *skb)
 	if (test_and_clear_bit(QBT_MISC_MEMDUMP_INCOMING, &qbt_data->misc_flags))
 		bt_dev_dbg(hdev, "clear MEMDUMP_INCOMING on memdump completion");
 
 	if (ret) {
 		bt_dev_err(hdev, "memdump complete failed: %pe", ERR_PTR(ret));
 		return ret;
 	}
 
-	ret = hci_devcd_complete(hdev);
+	ret = qhci_devcd_complete(hdev);
 	if (ret) {
-		hci_devcd_abort(hdev);
+		qhci_devcd_abort(hdev);
 		bt_dev_err(hdev, "memdump complete failed: %pe", ERR_PTR(ret));
 	} else {
 		ret = 1;
 		bt_dev_info(hdev, "memdump completed: %u bytes",
 			    qbt_data->md_submit_size);
 	}
 	return ret;
 }
@@ -1295,17 +1507,17 @@ static int btqcom_handle_memdump(struct hci_dev *hdev, struct sk_buff *skb)
 	if (seq_no != QHCI_MEMDUMP_SEQ_LAST)
 		md->seqno = seq_no + 1;
 
 	goto out_reset_md;
 
 out_abort_md:
 	kfree_skb(skb);
 	if (qbt_data->md_pending_flags && !qbt_data->md_submit_err) {
-		hci_devcd_abort(hdev);
+		qhci_devcd_abort(hdev);
 		bt_dev_err(hdev, "abort memdump");
 	}
 
 out_reset_md:
 	if (ret < 0 && !qbt_data->md_submit_err)
 		qbt_data->md_submit_err = ret;
 
 	if (seq_no == QHCI_MEMDUMP_SEQ_LAST)
@@ -2638,17 +2850,17 @@ static void btqcom_recv_vendor_pkt(struct hci_dev *hdev, struct sk_buff *skb)
 	default:
 		bt_dev_err(hdev, "unexpected vendor HCI frame with pkt_type 0x%02x",
 			   hci_skb_pkt_type(skb));
 		kfree_skb(skb);
 		break;
 	}
 }
 
-/* Implements hdev->dump.coredump() for hci_devcd_register(). */
+/* Implements hdev->dump.coredump() for qhci_devcd_register(). */
 static void btusb_qcom_trigger_memdump(struct hci_dev *hdev)
 {
 	struct btqcom_data *qbt_data = hci_get_priv(hdev);
 
 	if (qbt_data->category == QBTC_CAT_MSUBSYS)
 		qperi_initiate_bt_crash(hdev);
 	else
 		qbt_error_fatal_cmd(hdev);
@@ -2892,17 +3104,17 @@ static void btqcom_hw_error(struct hci_dev *hdev, u8 code)
 		subsys_name = qhci_subsys_name(QHCI_SUBSYS_INVALID);
 	}
 
 	bt_dev_info(hdev, "%s hardware error (0x%02x)", subsys_name, code);
 	bt_dev_dbg(hdev, "md_pending_flags: 0x%lx", qbt_data->md_pending_flags);
 	bt_dev_dbg(hdev, "md_submit_err: %d", qbt_data->md_submit_err);
 
 	if (qbt_data->md_pending_flags && !qbt_data->md_submit_err) {
-		res = hci_devcd_complete(hdev);
+		res = qhci_devcd_complete(hdev);
 		if (res)
 			bt_dev_err(hdev, "memdump complete on %s hardware error failed: %pe",
 				   subsys_name, ERR_PTR(res));
 		else
 			bt_dev_info(hdev, "memdump completed on %s hardware error: %u bytes",
 				    subsys_name, qbt_data->md_submit_size);
 	}
 
@@ -3841,16 +4053,21 @@ static void devm_btusb_qcom_deinit(void *data)
 {
 	struct btqcom_data *qbt_data = data;
 	struct btusb_qcom *xport_data;
 
 	if (!qbt_data->inited)
 		return;
 
 	xport_data = qbt_data->xport_data;
+	if (qbt_data->md_ready) {
+		qhci_devcd_abort(qbt_data->hdev);
+		mutex_destroy(&qbt_data->devcd.lock);
+		qbt_data->md_ready = false;
+	}
 	mutex_destroy(&qbt_data->req_mutex);
 	mutex_destroy(&xport_data->tx_mutex);
 
 	qbt_data->inited = false;
 	bt_dev_dbg(qbt_data->hdev, "btusb qcom deinited");
 }
 
 static void __maybe_unused btusb_qcom_deinit(struct btqcom_data *qbt_data)
@@ -3869,16 +4086,20 @@ static void __maybe_unused btusb_qcom_deinit(struct btqcom_data *qbt_data)
  * Return: 0 on success, or a negative errno on failure.
  */
 static int btusb_qcom_init(struct btqcom_data *qbt_data)
 {
 	struct btusb_qcom *xport_data = qbt_data->xport_data;
 	struct hci_dev *hdev = qbt_data->hdev;
 	int res;
 
+	/* just in case the BTC has been reporting memdump */
+	if (qbt_data->md_ready)
+		qhci_devcd_abort(hdev);
+
 	WRITE_ONCE(qbt_data->misc_flags, 0);
 	WRITE_ONCE(qbt_data->work_flags, 0);
 
 	qbt_data->md_state = HCI_DEVCOREDUMP_IDLE;
 	qbt_data->md_submit_err = 0;
 	qbt_data->md_submit_size = 0;
 	qbt_data->md_pending_flags = 0;
 	btqcom_reset_memdump(&qbt_data->md);
@@ -3915,26 +4136,23 @@ static int btusb_qcom_init(struct btqcom_data *qbt_data)
 	hdev->reset             = btusb_qcom_reset;
 	hdev->shutdown          = btusb_qcom_shutdown;
 	hdev->hw_error          = btqcom_hw_error;
 	hdev->handle_ev_vendor  = btqcom_handle_ev_vendor;
 	hdev->recv_vendor_pkt   = btqcom_recv_vendor_pkt;
 
 	qbt_data->md_ready = false;
 	if (qbt_data->flags & QBT_FLAG_MEMDUMP) {
-		res = hci_devcd_register(hdev, btusb_qcom_trigger_memdump,
-					 btusb_qcom_memdump_hdr,
-					 btusb_qcom_notify_memdump);
-		if (!res)
-			qbt_data->md_ready = true;
-		else if (res == -EOPNOTSUPP)
-			bt_dev_warn(hdev, "CONFIG_DEV_COREDUMP not enabled");
-		else
-			bt_dev_err(hdev, "register devcoredump failed: %pe",
-				   ERR_PTR(res));
+		unsigned int timeout_ms = 8000;
+
+		if (qbt_data->category == QBTC_CAT_MSUBSYS)
+			timeout_ms = 12000;
+		qhci_devcd_register(hdev, btusb_qcom_trigger_memdump, NULL,
+				    btusb_qcom_notify_memdump, timeout_ms);
+		qbt_data->md_ready = true;
 	}
 
 	/* pairs with smp_load_acquire() in btusb_qcom_disconnect() */
 	smp_store_release(&qbt_data->inited, true);
 
 	bt_dev_dbg(hdev, "btusb qcom inited");
 	return 0;
 }
@@ -4213,19 +4431,18 @@ int btusb_qcom_disconnect(struct hci_dev *hdev)
 
 	/* pairs with smp_store_release() in btusb_qcom_init() */
 	if (!smp_load_acquire(&qbt_data->inited))
 		return 0;
 
 	bt_dev_dbg(hdev, "disconnection: misc_flags(0x%lx)",
 		   READ_ONCE(qbt_data->misc_flags));
 
-	if (test_bit(QBT_MISC_MEMDUMP_INCOMING, &qbt_data->misc_flags) &&
-	    !qbt_data->md_submit_err)
-		bt_dev_warn(hdev, "memdump collection interrupted by disconnection");
+	if (qbt_data->md_ready)
+		qhci_devcd_abort(hdev);
 
 	qperi_tx_sync_cancel_sync(hdev, -ENODEV);
 	if (test_and_clear_bit(QBT_MISC_CMD_TIMEOUT, &qbt_data->misc_flags)) {
 		wake_up_var(&qbt_data->misc_flags);
 		bt_dev_dbg(hdev, "wake command-timeout waiter on disconnection");
 	}
 	disable_delayed_work_sync(&qbt_data->dwork);
 

-- 
2.34.1

