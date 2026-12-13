Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182765;
	b=kqi7z0qxF8eX6t09ZWByBwfbnQ4vQLUiUHg0yicKdNuQPdCu3kjAZITMbOTMvwXY3m8U
	 pTjyH/rHD7rf63xViRshDJQZ0Hc5b1D4sW3NP/P91Ku5Qj8S+owZrcQnlDZXHfxODvc56
	 aTTsBzNC4no98GbTscqD+mCKEktVrtyKJzZU8UGzOt8kI8W+GdCFfr9FIrxusmkAkQ7Os
	 gTuOyjzLWo+OAZWwdNia4KPdCNxidZZdn9hRLnjtEbhOb0hzVj4xpuOvsPGMyw+rtM1gw
	 a3mLUPEcFyGVio5GkWKVZiWcaveDWqf3Mj+uFt6bMNZ7xTpJO7LMvIogznmDqlI61xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WK6nEtrrxuZBBq8Wp5s9MZNx98S6CQhOwmQ2iMRPk4M=;
	b=J6tNN9eZx2WRkGCY+Tu3x/PlKCzRIF4Rfutq10Ekk2koBCuxgnC9xTJCETsEyUcGBRDO
	 FGB1wuG86n7Dq8+spMAtex8m77hUfprGu2vU3tMe6Esrtoat6V8X/QRzo5B6h5M3MsSlP
	 CpKR5QnS7XlLoyD8ya+s//Pvjh5DZRAa7374ctpqco8P9b/IzZnPnVPg1EWuix4mE4+ku
	 1PEtBeAGkjbV/XJVSFFP9KTSBUkpqOzEO1kRVezKu2zYTHLdvwA92LLJ0kA/hsP43yk1n
	 MMJhmlHfTuvvtxI2y5FwAM/3CnjqRXdQQMd04Ot/zmYIGzseGzTuIROLpIutZOymORg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eZgw/AQJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB8A606A31D;
	Sun, 13 Dec 2026 17:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZgw/AQJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDBE1F00936;
	Sun, 13 Dec 2026 17:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182764;
	bh=WK6nEtrrxuZBBq8Wp5s9MZNx98S6CQhOwmQ2iMRPk4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZgw/AQJJuJ7U98rCNW5fPFfg93d0+xdvD7REJLHR+VUg905P0mn+HN/ftzO0X0JS
	 yauPexzIjNIgf+2viaOiFSm2Xx6hSJGAUVwwByBBTKb+TTLsLH5Jc9PFah6rs13MKt
	 RMcElUXWL3kq7yFYumTvc17pFlbrqxA3JEySc4vsITz9VrAIH+recAgHB2k2GIXAZV
	 5LCCwORhaCkYhIw3BotUCZJYuIs+4pJUWsSItsz5FBGnKxPXeoi3pL7LfWFOvcWrsS
	 kw6lVV9Knrh5mMTCX1pChehkhFWKHASXf/a9uycEWwRcQiHbr+YaUp84Cx0FljVcFd
	 Rz3bCRI0sRNJg==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	Yun Wang <arsenova@a7snv.com>
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Date: Sun, 13 Dec 2026 12:25:43 -0500
Message-ID: <2026-12-13-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com>
References: <G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com>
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

> Please apply to the stable trees that have eeca795cec6d:
>
>   21139b3ac62ab1599d22e5b33cf571f9ea4193cf
>   Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

> I have not run it on the phone
> yet; I can test it on 7.3.y and report back.

Please do, a test on 7.3.y would still be welcome.

-- 
Thanks,
Sasha
