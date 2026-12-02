Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192069;
	b=ig9XUpCUbXQaiHxowl74NXAkdkJMuggGQFvMuTuFt21PbWp1xwKabKxfZcP4KR9IBJy2
	 l8Y5caaCnfulBLkzo7zLau8UpjQUJkkWj5ospoTNCbFgSNTD8mRfg56Mc8JfTqeFy4VZR
	 hv7h077SQMF5hRgyOc5lCfzkWVq/KEyNzuMAuSzt5oTnTxbQ94JsbN2tzaN9JL2yL9xjn
	 CvGzQodrGPA9QeEUWunSjs5XZg1Xl+N8TlUjOKggukCvUBEpfDoIoc7xztyOdSDaj8Zc1
	 vaL+1Zqv3a7Lwhib9DZDMgHpb7OYhonJcsOH2JohHSj4PWxkpcLxgl2VAOEt8KDPFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
	b=H4Ols7s0+yX5vQHnAA7DzL7CkYTfXYprdr4uqHjYuFhG7nEyDQucRw18Yahk+o3YFHyG
	 UoKNlqCe/P82DqCtn+xTzKKFtpZPoOOyng1EgOdw2ywlXTeADb6B0PS7DjVyOAVRWwahq
	 Jm/l37O0q5TLQdP3YR63sNxl5rxZHYuZ9KQWENJT2TT6YMXlP5xMhuaSeOclT/wCDcJ1D
	 XGGk5WWUPNGskyrrV8uMOP04Q0zkfxLJ0rSa6fqcRzOU1DSSw0quzRbE75CRIQ+4WMM6w
	 s2rCw4DD8KfzhLr7Xl/VMzCyoDQS1KeQVYC3LKtMgRKCrK5IJfoEMtC2sjXnuXDaOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3C1606A333
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3C1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4jN3048623
	for <linux-bluetooth@vger.kernel.org>; Wed, 2 Dec 2026 06:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=; b=GFBiCl58PgLgihQn
	7msRuGfRNV1E6qFtRabPqhUl6M6DYIJpmls3cfsUoaARRMDkfclldtOuHXaX1riL
	eSx6FKXpB1kdVVuSfudAUNEyhPBKPnSoiWaniT+r0RSzcpnAf2BVhZ4FUVluVvDS
	S9+KLW7PqgjCRfax6jjyvUndJGzH1cNxrV+256U5tTetD6Hyjrrn3By01+Lb61Qp
	nXEOEJ3xY1GcFfHjSXMCd80rswHgYEmxT0pSF9qXR6ToYBp2JrX1Opd/RMsJXV08
	wIvqe2EozMUO0fETGGuWW/A4R+6bzTSQasIFqZ/JZOhchscvFWB2lGsVkHeNpW20
	8QceqA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2dsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 06:14:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso1167584eec.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 22:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192067; x=1796796867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=O9I4G7Db9z+y/r1iKcgE3UJWYb+cmwl/njvb2JnSUiETV1hQ9lNZtCc4QrOy4u1pAZ
         9sDC/ulE1EMW7FjKSy9TQt6tnKYcl3AIup2d5dlUYkkeHxk8+i2LHeYX/fu9i93N8m99
         /eekXmMo+/h58g4ciE/h5Ym2MOGItssIv2+X5ylm30cSt5O8FmtWCU6dCF1oA8KTNEHE
         ZFoZ6njaOw0zadyConZ57a1or2RockzqbaRAwsygIHfzLg5Y6GzP3nypNV50KdkaJarq
         cRuEZOyuS3ROuh5yrBX0NePW7hv70kh6JLPGJ1V9mPceIkMFPm2gMIPMBoBuYS1nzo7p
         x6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192067; x=1796796867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=ZV5V8SydgfmhOP42A4ZT8qEnqZXJbO1L/fXr7YwG/echOAhNG4uLnU+MU/tjn5ta8D
         PSbeiLNfM0fDBNgmlpDmbb+LCg30pVoSTzA1O8h7w2ZW7oCblX0E16+NnghLCKBkILce
         oEqrcQhfH5oBxw6H4rDyCZbAqO+sQk2LpvQIE/o1G0j08sXrl/xbrjBM8X2KI0SY1Zng
         EU47Qt87QhTSHA8H9ya6rUf4w1kdcln9iAd+rosTE+7xuxPpQbbwyyRyiMExd7Aan2uQ
         Q8V9GzfOdpZnZUP9KSVYEOsIpaISGDWYN8Yfrx1y6HdcjWMn6yWIi/e5JLdDPxkngzC/
         dMNA==
X-Forwarded-Encrypted: i=1; AL+hErEseKnggWD2frY3yg8gtbMSJq+nmi8LI1/yOfD0jwjHvVPxmvL1PrIieVfS+iPalj+jAN7fT7VrvGuIs6dtj8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pNoSuYn/yB9XPfXsRPkHKfxzu8I4szy+s4RVK5FZPmBIUrCfd
	yunBlL8uTjCRnlH7v63gz01b8fYGKF7QsVrcyJcwGnkEzjiHjdxtSKE4WCrm7Tz+cLl/OR0OBFD
	aUJvBQpQ8VFbZvWr4GuVnxBdYqe7g/QBSS2Kvz0zziUVQgn1sbLckSaLFDic/t0uxcWA2JiIog4
	Z4N+s=
X-Gm-Gg: AZFdTZdrBvjAne49+RFXYCwcBp+Z7ZwTqAf9aRNCGWOH06mjoiu7EQkat0rXRzEA+u5
	fgqrDw/qNJYo3qqV8otgJzmL6B/rzOs+xq+yu+Ungjv7l7iqTXB0A40v5ASzIwcg3iNlIcMAreu
	zmdZy+LDUeA1ScQv0iY/f6zx9ITI5BwW8s82ZcFy7D1rFItdTNAzkOoiWLaf9YkDZvxnDvavRBm
	/feUQIAJcffszo52D8BO6YcI0StWVW7F7BgSAq96kKTuOtJCyx4+x58KfkoonMBhReSYni4wsoK
	PM2XBTI51JhaxhBxNFfGHuPMzR0rSXbrbkOTOKgEPDIYCv4yWaB9ZTOIhSvm6UBksjWtgF3MFGC
	8+cX1B/efyfWRJrOjnttYjneeyMbv8TaYA3RAZu+NNRfImehbocThQpwvTEJNakQnOrU/7cES
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294342eec.2.1796192067147;
        Tue, 01 Dec 2026 22:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294311eec.2.1796192066623;
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:05 +0530
Subject: [PATCH 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261202-b4-qcc2072-aux-v1-3-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb744 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: KQpasPyGJRM40cOnB6fR1iPToG_0BUzn
X-Proofpoint-ORIG-GUID: KQpasPyGJRM40cOnB6fR1iPToG_0BUzn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX0qp4VoDwoq9Y
 cPHiF2TwA7yZOd9lQOUK4zxEdkDOPTUG56woiFu+3R8SceaRsPsx7LFjpvqSmgk3QmoX3waV+70
 xhItKeha/F4EgyVrcyER8qMqC25Rqm8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXyoFwsTU5k+aE
 FksDP9dd9tD5be5eXZPWIGNh67SO9X3nnw02rQWFltLrxUZy54V8r192qDYMs837hMSx7/Mp1OE
 I4zwUz0mNvL8Hrcgr6DkBZv53q1DShObZMfBi0s2KExfhC2U4PhQyz6CLU9AzGIX6zzIvDRcbbp
 tO6g9T8w0HdN/RhPz6onnHwg4MGXdlo/6Qw2QzyXg7+GwJLXhJUxo4ZXK73rOkukk0K4etXvGYR
 LTvEKCEAABNYfYu3Xxor04wZbYUPeieJlAOaGhhdDEQVNcWxmQ6euksEzXRekwwyd5STFpwOFm9
 6QR8l45JyXXH6dNtSzt7LQMoy0Q8wR20gHXN0ZaCjUz/G8D87Knyx04SM2lI6ImhAP3dE7TX4TN
 f7C3UCT61PRLmLWa7bQsNwYt8J7NCwjpDbq/REOSBUhhhO79L8JiijCYfxHpIJ7JCqeMGZkEFwF
 Eu6J3oN1NSDyOvmfdDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index a39015290890..6e64a1b86e84 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2964,6 +2964,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

