Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847348;
	b=KJz+R5Evf0KvnlE1XYdd86cVKmiQIox+ZFp+7aV9kciXPcvIj4Bg8yHqW9q55wffClFk
	 CDIEOwuWLld6qGN1hHN/Qk+Osz21doaBEbEZz4QlJA6TWp0XULGhqWvkmyo/Qf7/SY+Ky
	 J14WXG5HhIsX0/49zguyXgo+Gds4VGt42W5aQQ64Wl2k6J1guP+JeZS6ftRZUVecS2gxI
	 1KM7JnhzuxXtR31BuuJuVq0HUwcJTGPqs8m1bYnukfI+f5/ivdvx2Ln+kydM5AMTwN8p9
	 Dezj2P9zIM3wc2XFtWaNr6GPu0xklJlxmDki6/Khat6xm2TWLoMUt8hhpKe53AJlZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
	b=2+hBqglk4Pd/z1fOX8VpS+qCZzud0N9nFobtow3V51rcrrppU7rQMvG+yKFpJmmcvvad
	 t3bL6fQ7iDNiWvGumAIFQ/mzhFzABK70gJJmXS44qYo0W07OHzo9NJrMoXtpVsENyYAO7
	 h8v0sjIJIfwVds3Xvivphuf9HIGorh1CngrWDVSnNadKPL6e8yibSijcUdeXW83GpfaJx
	 cp57IwzMCA8vNNaUYlx90X8WQjvkqOFQlhX+rE4mxOC5/q/80bwrQ8HO/4hGPZ/lA1nZ7
	 zjIO7ZsR5CrHX4IdQxv1brJ22wIXG5Q29LLTD+Ru1AivW1ZJ6kgGXMlKA+aAbVHUrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D716606A335
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D716606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9naSI3015856
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0CNGDPWbCF8
	fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=; b=aZDUVgZnHLi6xdZtyzoROpyxJRh
	aeHeGt6zo0rXWPrYUEbJCtAc6+QhNisxLTmrpS7onfzgyQF1W1gbs/NQs7rsmNY3
	IAqbud/SjjUZI0yDLIwBUyQFqRf3jVOInVoKGvuCpX7tLwBORGXxdu94ECcCzlGD
	iwP5KlpJ4UDf4aNX7N0ghsJtDcKmCX5xpc2F5mclZE3mmpfgvBqIlTx50wq7iFNS
	fcBmuuKPUaGp2kdJgF3/8txrMd4+VPLDsAV13Gij4AlINoPbax9+3r3ujfPKmi/m
	FPdpKpO0ZmCyphJPzA/L6uBcQPoF3aiRW0+jkmNBzKzeHZyYoe77mK55yKg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188qps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b23f91cd47so93200c88.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847346; x=1798452146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Dy84vHeHUFrmkqBAPIK3loulcUBaO1e42cg9EO3T8ILRQaLhiR95VXIYL58BXjbnSV
         Vojlx/ax5QmW7Y3C18B5PFt28Iad5cVWYotFLnXjMoNRS33+bvyLTmEzN87woGO65NpD
         nbJYk16BiDk8FJKJZG7oUZPInoB1CToka9jp8Q+cH7bSa8EyHXtq64xDDQTN7DJL/cGN
         UB2y4Xa+8O40M0e4YMQxu3aUtzz8GB8jjZOBF1uUmpyeoB9zJpfuUCnpdNkdHJpKXAKo
         v2xGgeEIbvgWPftyjPywYzLUU0bRV2gAeQzGSAXbUeWTHSeJk01o8juESEbBAVjEBo4V
         SHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847346; x=1798452146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=qT4uVpZhGGkRMQxSVwSl1hvtS3R4r+AwSZb4R8vYuU+gKA2MS83p97UtyCez/dzS6w
         NJ3EqzhDYuj/cWQuM4C1tum11dpAHEl5IIkMGKTq7LqwJdjh6GlJOgtMEbnvv2bNwjfJ
         I0sJD0ixSf8wxhNRb941UgPj7a0vsLStVg6LG8bstzoCc5F6nGnuFPynLfEI9JadQ4YV
         lHxUKqm0v0LaisYvqK9lm1C/Qu49Met7M2WepvkmHWAA6qyXTi7ZPXqtW+mVO+d6aii0
         hiOobDNswXQ4BNqKN9y4ldQpj/vIFPvm3LeIvazHUjsKiYUidPrbLC60WAfGe541lMd3
         Hc9Q==
X-Forwarded-Encrypted: i=1; AL+hErHqnNzGSFlnIjddlpDuCFXNzEwlzUOd0mDXruQV2XQJzrsq3DtBxBgUh++RbAlNQSqGAbhFxLElse/TZMDfzeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVjZegfB2QVx2xzkNIgIbmD0a0giJ7Jy5EhRQ1YOUu4L+G6+Ky
	UjhvDkFk63I6TL15dUp9Jx2Dja5LQc7xySTWkGpR40Jz18Qx8hTJ+aJGufMRlC2dDtLWjU/aXlD
	TUAB7IEe6B9kuM55OR4u7gq6dwzs/yybeGCk1D5LRoQyRoJj8rb0AXv5CNyNtJswMDRdhU/M=
X-Gm-Gg: AZFdTZf+nb8j3UQDjcfUx7xS+n4qM+DoqLgrALlI6VmLnVSDmNhLF3u2F8IbTDysKBN
	eXA8q8Ngvs1gPrrrwFPDOzReLQ/FooORg0RcQ+URNarx7kQnkgv016cbUq/uaEpK6gK0pXFqXU7
	B8miLUTPLmdofOS1Q1zGra1Gw7Kn5y0lqPgQQk/TWSsSwl1Rwp09KnncxdvU0hUx3O9xh+QiTKO
	U3vCIWIj7DPimuqwmIX4DZW/A+MM8EpqF0zGingIf24VmvuaPsrgAyPZPWGT68v+2Nx4baf35kS
	Se9Dud8TRYvVpJpO63/HzLwlDMBJvs3PEqz88IR92/koSIvyEhT4LuhYAgJE/6OITSe0kzDlv/m
	5/rYUwQ58/KC0Qdy+fU0sSAANqVNIhsD0Wvu9nrwNqUZBqnqLm2nBllouBsRvkJL8/Pl22xb/LC
	sXyEiijSQ=
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089944c88.2.1797847346086;
        Mon, 21 Dec 2026 02:02:26 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089866c88.2.1797847345333;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm22411882c88.13.2026.12.21.02.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:02:24 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        krishna.chundru@oss.qualcomm.com, rahul.samana@oss.qualcomm.com,
        yepuri.siddu@oss.qualcomm.com, vivek.sahu@oss.qualcomm.com,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
Date: Mon, 21 Dec 2026 15:32:18 +0530
Message-Id: <20261221100218.2834257-1-wei.deng@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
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
X-Proofpoint-GUID: 6yfNUPx4lA9g2n2SeAIDUoTr4ZE-9kQG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX2IGTbpAshH9l
 sDjVnTj2qa6t9RGPHY5xK72pKbf5dedCYK6FrZ9LCfUDvJLuiwAEPY/RxRtbbMrvqk2ZmxGQ+dv
 En9xboreneioD1iRbpdABAQf7woJnwc=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28f932 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9S7KtYqORQ4VMwPDD0IA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: 6yfNUPx4lA9g2n2SeAIDUoTr4ZE-9kQG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4+Je37gTHv07
 qGtbkVE8y2r+2o0pWjQmMcX/2a7JDxUSnM6RoQ7WpLD/3gN9b28KuiokHT8ohjo5QUT2ThpY8pW
 2kuhY9xBXes3xOferbFezdpYjZpsfHyctUj/JQowbP41vfLZWMt0/xQ4qDtb/ZWcieWQaJWQ6nf
 UsYW1LtE+liCoq2mbv39cA3LqKSeO9LjmA1kzu2aH+hve331U4+Age+SkfhN0ZjHKq9dyzV8Pmk
 T3j2K/m2FoDlclwB+jqe2iDmO21vLRlXqgDlU1ho3QC77XORx6OuYbU3qK5FLpDf4O0lvv5/nM9
 q54dfXsV+XJxeEKyiPOco4mNmwlPoMZ5CRXW8XktinBm1cM5NtqvGsDNnTXSzZiIAxiEV8YN3ht
 RndltUCftP2j95eLCy6Lfl+CMHFMrZ1elWtjmwtOtlGZu6JdO/NoTa31hjzhwHY2jQgfP85uMKl
 1xbmd7ZReoCm6t9pg7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

Hi Bartosz,

On Wed, Dec 09, 2026 at 05:31:02PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> > The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> > UART. Like the other M.2 modules handled by the power sequencing driver, it
> > is not described in firmware and is discovered at runtime over PCIe.
> > 
> > This series adds QCC2072 on top of Manivannan's rework that instantiates
> > the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> > devicetree node at runtime [1]. Since no devicetree node is involved any
> > more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> > plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> > it in the hci_qca auxiliary driver.
> > 
> 
> Sashiko failed to apply this. Does the series have any dependencies?
> 
> Bart

Yes, it depends on Manivannan's auxiliary bus rework, which is not
merged yet. Patch 2 modifies the PCI ID table in pwrseq-pcie-m2.c and
patch 3 modifies the auxiliary ID table in hci_qca.c, both of which are
introduced by that series, so the series does not apply on top of
bluetooth-next/master by itself.

Also, the cover letter references v2 of Manivannan's series, which has
since been superseded by v3:

https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com

I will rebase on top of v3 and resend, and make the dependency explicit
in the cover letter this time.

-- 
Best Regards,
Wei Deng
