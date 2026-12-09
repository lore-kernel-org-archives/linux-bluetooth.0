Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786646;
	b=YWIRE6VXFCtwz2BveKOFGpU6Z/r5hNGk30elD3EKcizvJz3/j+w+h23VRrbY5g1vsQcK
	 WnFNv5Z8ebdOlZK1TSW8gGow/hx+u/ZXwGjmo38TvSO6PWhMzDN1+QmsuCGP9xjc2i8SW
	 0mIaIOtVbpIKQlMF4FrGHaOkTxSrHRn0i4YabJkl38EOH43ntUH+5Nl8B17EqlqrF3r7j
	 ZVCJRhhI41+ma7Qf5Qo2jEud3NBb7hM/o3LUngeWoA2YRZy3KwrRGbLVhjLd8UlZhCyUJ
	 TkDH+aiAywJvCbuXjiqWvSdeEU8D2DMGPn8ELBWOXB6xhRCD57GasaOliq3GynyZhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786646;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Z+3Mv9oEwvZWt/2Aq+G+IABAExtzPuPbip7Ns+q9ZPw=;
	b=FooRUjBvthyRKLmJFGC1PI3gz3efX0fw0PEFGdhng2EWCeuD9dEsCxLDSeWrjBo08nYS
	 E+BIps+y4xA8rj3Q/T+s6EY8V31uNZHl20lIt3NUzR8Zh4hudrE4zmMVppcQkWbZiPKCH
	 vK0l9nIpEbQY6zbqu1uZrEacD4ppE5VsKdkGH4KUAv6gSFcY+bBVtzXTjmDOXnEW9Og+f
	 Hb2FQgjsWxxWDhlcq2UFFGwZ0ixe1llJhCmoO57jbPSZqPstFu/V4ZE9ZW/MHDYjPrRzb
	 3lBg3wI3BUwkyR88Xuy5dknspbd3z2l2wCimHqpd1cNEPVCQmhuFM7sPw7pT6Vi1VMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="SqC/XM89";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28B3B606A31D;
	Wed,  9 Dec 2026 03:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SqC/XM89
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Z+3Mv9oEwvZWt/2Aq+G+I
	ABAExtzPuPbip7Ns+q9ZPw=; b=SqC/XM89C9OgJsSdvR4zkMUKrqIckPxbRJ4Ss
	pLTyt0eFJmlAcEeOXLqW+WMegTBTOLj8g3Gjfa73wdB7PLGG3BPUNDIIeSzk6fVd
	GlLYDAPgTEh39PK1m/+v1cWcCxprkBwckzHFwEDgWjEH2Dv/wJ3XO863xwXzW+Wm
	yTKlSY=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBXzTHGyRhrO4xBAQ--.149S2;
	Wed, 09 Dec 2026 11:23:50 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 linux-bluetooth@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
Date: Wed, 09 Dec 2026 11:23:50 +0800
Message-ID: <179678663006.2882865.11928220831810406634@mail.ustc.edu.cn>
In-Reply-To:
 <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
 <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgBXzTHGyRhrO4xBAQ--.149S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr4DXF15KF1UGFW3JFW8Zwb_yoW3Awb_ua
	n8uwnxCw4UGF43Ja17Kr1Sgr47KayrWryUXrWrZr42yrWFgw1qgFWvkFy3Jr48JrW8Zasr
	W3s8tF10k3429jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07j1rWrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sXQaNxMAAys1

Hi Loic,

You are right -- v5 does exactly that:
- the driver patch is gone, and the binding lists WCN7861 as a pair with
  WCN7850 as fallback: compatible = "qcom,wcn7861-bt", "qcom,wcn7850-bt".
  The driver reaches WCN7850 through the fallback, and the image names
  come from firmware-name.
- WCN7861 stays first only because it names the part: firmware images and
  PMU rails are board-specific, so the name keeps a future board from
  loading WCN7850 blobs. Against unmodified upstream schemas the bare
  string matches no schema; with the pair our board DTS validates cleanly.
- Do you agree with dropping the WCN7861 entry from the driver in v5, or
  would you rather keep a single entry? Both are fine on our side.

Drafted with an LLM assistant; I verified every claim, decisions mine.

