Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239049;
	b=xycaf2ZbkEEZ9T+RR9gi4x2UKRRNirbr+hudArKIu/kXkPfFMm8sXC3mhL9C4+cxh4ts
	 j+yp8qHGcBnrLUHyJhW0bynKXy7gk3vGs5Nh80vaQkhcQzzB9MbvGnaAn7YJMz6lZEiT1
	 48v3tArcmpnZ0OXTJ/AnqeAUr0Lsotxo9tcngwdBwSBNO3b04rRYTKz990y9Plr898wFq
	 NkL/bD53rvFQRQd0Ap6ffDcABl8RsU6zjWGeOuGSmQvvFsBbHuQEVwYw8PqnB3ZCiOpzl
	 obQUvlhmr4K8ZhTSMdfgUQnnz5uzlwySGcnvVO1iW79LoqHroWMymTtzMQHROppiRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239049;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pR6eEXrNAzU5yGgk7sHorpRxmpAs1o0vRUJDCujuAhc=;
	b=2d7ScPUHpNI1lRdmNscXGAG2Oi7nPPPG69ifVioHdILfzGhP8f8NSfjgFHJGl0yiiIB7
	 aIG2LZrGsnVqE22WnRoCplOHk5owMo2v3nZa9iiykXbWV0/QkMekKTW2MxUAJanlhSd+K
	 j8hIa3GjMl2/jphV1uWF61X08odvmYcxMwgHImN1UP4wqdpiRhVXAgVSVMBgccl8lhepW
	 6YIeJc+N0qyjAo2FSU3KTXxPFYecj4mOJPBhWVEX9FmX/ibAPy7YtAhQr+y9J0XmQ7LwH
	 Zvx3kgaqawQh0nIDDhs6DStK64YYKNX35tlsECIZzQi1CBBf5qF4XoIVRvQffBQgzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=iavXpNFY;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEBA606A320
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 22:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEBA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=iavXpNFY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798239045; x=1798498245;
	bh=pR6eEXrNAzU5yGgk7sHorpRxmpAs1o0vRUJDCujuAhc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iavXpNFYDfypCQWYJt0vQX8loZpxL8xMpLk+pW03apE1xALinjgIAFqpCd9qe9uoi
	 pForCR1CHfEq3Ht1dciA8r8xU89n2G/TFLCVn1kNIgzFPRfYSiJTjvHFyFLHVhuSFu
	 XAaOfTKvtfCXDVJ/zf2qLO8ifJABn0nuRhcAxyOD4l3ihcXfVe3VLWM5IqR1Babiln
	 jDy0HVxUauAkiibsxsmAhbOtu351NV5I9/exiup2izIQW8v0GaYengz2GOrlFkNdHu
	 DhCO5YyBlhlUtwPE9opMTRfjH4vRUk/OH6WVMCbDwFEEc+c7hYiXsvk0XNSyFr56uQ
	 TrwowYYgDdLyA==
Date: Fri, 25 Dec 2026 22:50:40 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <qst0RJrX7ZD-hA5F1bujqsjE9qQh3U4HSHxJsMZBAPD0hBDd5YT1JyBDAVntrYXjD8pCNTGoFFPPKSKcz8UyVp9kw9kx6M9b0kHfWvHWIRY=@a7snv.com>
In-Reply-To: <2026-12-25-1-daily-reply-r2-0001@kernel.org>
References: <20261224174346.3616894-1-arsenova@a7snv.com> <2026-12-25-1-daily-reply-r2-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 73bb8301372f902100b7a527edfb35a65ab716c7
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 06:26 AM +0800, Sasha Levin wrote:
> Could you send a v2 of the 6.12 series that takes the hci_qca commit
> whole first, instead of folding its hunk into patch 2?
>
> The 6.6 and 6.1 series wait for the 6.12 v2, since newer trees go first.
> No need to resend them unless you change them.

Sorry, my fault. I'll send v2 of the 6.12 series first.

6.6 and 6.1 have the same problem: when reopening the port fails, KASAN
reports a use-after-free there too. So please don't take those two series
yet, I'll send a v2 of them after the 6.12 one.

Thanks,
Yun
