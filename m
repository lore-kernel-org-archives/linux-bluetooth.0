Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447886;
	b=Wcimw43Hatasi9MGwj+Lc2OAiT5KQc4DF/Ab19UfIbqu7tZn3YSB1hWJTo7tY9Nc4e57
	 4CByqMcXrtZJK0w5BGR45aVVJrTko7+CktdD4t84E3caeHEjfQoqF7hr9nmSPtfyY/Ydq
	 IsyQQ9XjFXmrzn89tY0QAtEdgcwzje8IMTLiffC/1UUl8+p6WBwb/nBUbcfMQtnUURMK0
	 yMoXn6uqfrV3AeXZlNVcIBp2fcbKe9KXi9Yey20vDIWhxqCPCZbCK1tLk65aXgbFHA2q8
	 Ihr2h7rFzz0l6GcHZHdEyQgPJIRgXOBKgpN8fS74RoAvnDhZSqdSPcEsZNtMiAmCOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
	b=Mm5OSsboA2722DZ1VKdqR42QnVMpA7n5uofLcOr6hjoRHUuC6ortOaKrqrszXoSn+Z74
	 mxnOrtOyChyI6YrVFAppk5/493Xm3TOzhqZQttfeDhpCihffsRvPKzXXljdI4766OTZm9
	 fYm7c5SH841tRjlUH2gM+xwgBwQADQzNrgWcspcpjf+BPIZpK51UH/aRiNR6D3PiX0S+M
	 XfmVy6SfmeTB2Vzt3h0G+CEZPktmcRvDBia18dQiU0kUclFyUjqlRudqNjhWVnx7afHYD
	 rZcUya30naE0zFi1VvTEvdVYWC/+qia3qCE3WEgrBuuNqQiuI0HD+MAxyeNb3GerxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsFLTxwZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLFl2lD8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0548B606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0548B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsFLTxwZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLFl2lD8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIHk2618359
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=; b=jsFLTxwZLr6x0eDU
	dpmwppnNTQ5BCBEC+xwMA8RnAC6sKzoWFerrvsyZRBejvWm8fOD9uQSlX8NAc+nU
	tnXLtQydqzM3cvaqNunR4yyc+fCTfeWmafOZcQnY7w+4tka0G2iUZ1RJQsHqXjqu
	B4Yah/RX5rbtx9pYGdiBd9mLnDLikbbXRZr1g5Ev/ox4oOMTc+f5RYLXzA0DeJhr
	+Qa4UDB2vS/kRHGQ0vktMmpfSef+nwmWgfTtgPKORJjEhybXzfaoOxor02gEurLk
	8pGSk0JJpgQaqsT3sKqi19ucVIJ0y7WOU/J1qwTIG815lVrUWGhH77mWuBJezm9h
	oa3VDg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vjd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d4ef14eddso101625eec.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 00:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798447885; x=1799052685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
        b=BLFl2lD8AMoxOYdVbQXVz+QOVa+PL5HgEJkUi2glg3f8ijOD903UXq5tq+rHta8tpN
         hNLLz5GPdZRZt1fWtjLah5AflFD7rfSqyrNmLr1rO1rc5b9o0tX7hGmdpB1p7Tb0sFzK
         SF6DP0JYXBQDg2fUCy6Mtz7WAS4jCmmOFCVro7ce0378T2zO/DKIGPMytguSMZfAJbrQ
         3ahKktQwPNPQoB0tHe2N/2kwdf/tcGWHjT39CQ3BYNYgeA7c8QSfxgnpfyQx+he22tub
         gkfi9zEdw60xTd56pMKrbgqegFhO9COeT8ZAXl2Q5A5b/MJ1yBH13wFyxBc+ajdhyhey
         84Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447885; x=1799052685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
        b=wwUt0ID4dylY3vM1YlSjYHNVHwV6Zp7ANMgyyLby/QDoKzGr54pdGjL8CdtmkaFPmf
         V4B/OiONkPgL7ZdWCxSkXbqhumTmp7SnB2cd5LVRoFm7HIVAoCEZrKU6pE5n7lWtHMcq
         /S4HNGm35KVkhAm6duOJIbBaU11M96ma3lRsgNMuCcwvSV14H6hqUZEPyXwsVxJ4/fBd
         mH4FzlXt4DSv12/DD3SeWzD7BDLMz93E752oedF5wAFIvfXUM5DMOF2LzWz6NhMO7W4I
         uYtQ7LtxKqgqYLq3lxasKh8PCKhcOIVELFUb8OC7hEiOcg1tARqaibJ5hKVDDoui6qZ1
         dV6Q==
X-Gm-Message-State: AB4q+uHI+hfvj7JS3W1yV58K6v7pp2OfTK4ZJoHPb5yoAgLa681FAZL7
	0NC0fr/E9s7/wtbQoOh4t5o7dLIj1CKRC6/GDu+GCn3esAZryZhBz+WloD3SPrBUr+/sX1ctD5W
	LYsQPDy81KD9mDuk+8lKxyrvfgQ90KgdhLycMdhy7kLsH6yNXqE4ocjyFtGWddq83KSg4MMY=
X-Gm-Gg: AZFdTZeEKhLfToUPU7Q1X2G4pUtSLhJizRLbXpMwSdYGcsu/mtrvH4hzTwdyVFthjeV
	X6PeHseS7QyB5Ypj+4OJweNHmBpO0/tYaQXfMuiR6Xl5BoUMXn4FLwBBJH+1ZMsoV2ZUCUZD7S+
	nh2Un3SQ7E4nk1bAeoJzR3oQP7O3sOoSZ08h2KbAtXlpY1jNJMJlqUM2P6BC9PYZ8Ev+aKmY934
	5a5DiAWqdDem95hwyhrwaNJg2tcQo/VY/TqL1o8yruYaF/CAg3I69/g716XwwhWxt5PQNdO3EHb
	AIAxWxyQZlzhPk5ZnPmRsVdQllxEWnRLkVMmfpRA5sYa11Wu5bbBPf99qXq/eZfQK/ck2lVSL2G
	fM0e0iKLxqjmE3Mrxv8/aK7cwDMGamTpuhDLHWRzFo2SFM0pBlEknWtwfvtw8ZL3oNtp7m+Ypat
	qVSNpFDMygCvdjbnGFslI5csIwKsWqbw==
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr25813373eec.2.1798447884542;
        Mon, 28 Dec 2026 00:51:24 -0800 (PST)
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr25813339eec.2.1798447883949;
        Mon, 28 Dec 2026 00:51:23 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm65997526eec.15.2026.12.28.00.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:51:23 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org,
        zijun_hu@icloud.com, linux-kernel@vger.kernel.org,
        luiz.von.dentz@intel.com
Subject: Re: [PATCH 1/2] Bluetooth: btusb_qcom: Implement and apply driver-local devcoredump
Date: Mon, 28 Dec 2026 00:51:22 -0800
Message-Id: <20261228085122.3642811-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
References: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b32230d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=P-IC7800AAAA:8 a=jYpqKs97PqQH9UtxbbQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX6cHdGTUz7jC0
 HIGKs3d75qQNDgwkstm5AtAAHwA8PLDWSMGB477vCdqo+cnv2br3rFfvGWALv+6/8iP3nHUCK97
 EDWdGd1wQUuspm8A1xm1lXtokoGnitQAcXOWuANA30YAhE7cCXmob01/VFbGHwkPIge+0/E8Rj+
 G3lIk/ZGZb6hC3gsVnSLmlhFwVAZsyG+96s9ariFj3CPLHFlD+eRStwNvNeNaHs8bGW59n/a2ZN
 v1zcw6DWVenp8p88FIf7ejWZKbMLQWNUFYLhGzI1TR5EDYEggXDlLg039sZ1iEKN4IRaQIeZA0w
 DGeX8x1/iBgoXzy4aJv2RXCskXbDHLkPZWqa/sJYcXRBHUnvrWxNk2DdyClEvBbDK8b+6OJCldX
 FA+UPM9oH4XjKBNTlYLYexyH4zP2esK9+2GWfINt3f8zBvxPIQGiVzKpdnx52PVnLwBGzG/BTtn
 S5lb2aOQ2HZEDrVA4nw==
X-Proofpoint-GUID: jy7sTHFaVey1uoh4JVnPo2wK_2dBygXp
X-Proofpoint-ORIG-GUID: jy7sTHFaVey1uoh4JVnPo2wK_2dBygXp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfXxqeNu/QRW108
 bMbMyUCxTpts0Ff0RaPU+r0D6N2EUGZ0eCik30LFQBIU/fYQBnUvx+NXxme4G3vugAev0upHscN
 Nixy4jbo0Nu3XK9Zqj3FXP5h+D3lamA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Mon, 2026-12-28 at 08:32 +0100, Markus Elfring wrote:
> …
> > +++ b/drivers/bluetooth/btusb_qcom.c
> …
> > +static int qhci_devcd_append(struct hci_dev *hdev, struct sk_buff *skb)
> > +{
> > +	struct btqcom_data *qbt_data = hci_get_priv(hdev);
> > +	struct qhci_devcd *qcd = &qbt_data->devcd;
> > +	int ret = 0;
> > +
> > +	mutex_lock(&qcd->lock);
> …
> > +out_unlock:
> > 	+	mutex_unlock(&qcd->lock);
> > +	kfree_skb(skb);
> > +	return ret;
> > +}
> …
>
> Would you become interested to apply a statement like “guard(mutex)(&qcd->lock);”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

No, as explained below:

https://elixir.bootlin.com/linux/v7.4/source/include/linux/cleanup.h#L148

"Lastly, given that the benefit of cleanup helpers is removal of "goto",
and that the "goto" statement can jump between scopes, the expectation
is that usage of "goto" and cleanup helpers is never mixed in the same
function. I.e. for a given routine, convert all resources that need a
"goto" cleanup to scope-based cleanup, or convert none of them."
