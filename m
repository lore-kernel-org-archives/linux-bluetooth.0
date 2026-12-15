Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366956;
	b=EUlfC2fAXRGj3fiwt2V7Y0nJpMiR7iHdLnlJzmgYNE3v4V8YDI6MHxc6qe5zcl4FVdrD
	 VulfvT4DmwSQu4oIXRxOpeTRXcUc5qNu8/hZ5NXPbpxc5UEDy/nu4lUll7zQtUKj8xRFt
	 GopgvKFJrqzTF9FHBUg2Nv97SX1o0ax3zOfB9SGvGMWQitb7tpfH7+BLJfQuMd2gZuV9F
	 O9bxbjj+l8gkn0+7RvfDQ3H8YaO/LXZObzo7xQ9h4d0+ghJ2OzmFWRfpdgnjHm159AaYU
	 tM5jnX+ODTgRgGZUoafhnE/pduHNs7qGT/oa1IKJ8KMnfPUX2I/YFu9MlYnDCxQMYaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=efJU/lr+fwPBpzfNgN0LeUpxd4DS9UaHUMsoh0zYe9g=;
	b=gz/cLjGLvQvdgofXckEZQSfShDss/xf1tGz3wxFh+BwssO1c1qnVyKESwbdEZETlC3sg
	 p0bsBQGSFo/ClVm/GRGTvKSr9UBiERJ1NVrOeKMvSSeVzr9szDiXssP5aRibvqQs0/tI4
	 CL2WgmzSD+wIx6/KOLTSUponf8qJZ+Hv8bPd9ROoku+vwMIiDqIbZWeDl0lozL2rSm9oZ
	 LJjmBlfZc8pjTucBIJHGyBIGXy7zDjT7od2BvXOTrA9kgeRh/7stbQLwl+c8BE/iEQXRX
	 cqMPPK9LYRCK4EQEnS4+8RFbHJkUxbV+uxpbEUq5P/hatUlUQQuYz/ITtYRFeFJ0gvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGzTNBng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AF3606A31D;
	Tue, 15 Dec 2026 20:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGzTNBng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC2C31F01568;
	Tue, 15 Dec 2026 20:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366956;
	bh=efJU/lr+fwPBpzfNgN0LeUpxd4DS9UaHUMsoh0zYe9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XGzTNBng4h34d8bQh9tskcAejfp9fdcwnlvUo2KkBN0RU1FcGXe94GyUOVl+WjNF3
	 1/tdV3fG0y6qia2JhPrdpfWGr99y1sMFqHFP1i4q/MoXn6XksIxWOfEvRIf0qoGiJO
	 LQKU+3wbKVh4RzumpnuSKcbFIUg4L2u+CySyGD0kCkdokADWNK0Pir4q4cXtt7SX3e
	 BzhPrz8MLtc1VIv1QKm/ZDwzW3nXGxcE40zCT+zeVM0N/ECP85YYg/u/iEQ25awmXV
	 58YEBy7wTAOSVKsrIV2W/w/ZC+sB+0feh96IZSiIS1ke3BUx8xlhFjA+6z+T4nkonT
	 OQ4JT+/KxMdjQ==
From: Sasha Levin <sashal@kernel.org>
To: Yun Wang <arsenova@a7snv.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	Michael McAllister <me@michaelmcallister.org>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Date: Tue, 15 Dec 2026 15:35:33 -0500
Message-ID: <2026-12-15-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115054.4052254-1-arsenova@a7snv.com>
References: <20261215115054.4052254-1-arsenova@a7snv.com>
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

> I would keep 21139b3ac62a queued, since the oops it fixes is much easier
> to hit, and send the backports once 0b70f26a31f3 is in mainline. If you
> would rather hold 21139b3ac62a until they can go in together, that is
> fine with me too.

Thanks for testing this!

-- 
Thanks,
Sasha
