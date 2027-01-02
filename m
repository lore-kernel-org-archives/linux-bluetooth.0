Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907430;
	b=LoF24XSLQh/qxQZGkVzvotA75/LAltjyfyq9Z6ohLEb4zGrq9J2JvM+Z4AaEWsmUR4OW
	 bXGVgGs/GRqWaqMym92zFcQoFP7tDUNz0EMNpsvHDsBXIV++voLBy6leWqFGcee7RioIx
	 0IBjFvWJ/uGS3v0Ov1dL308dUgZpc/KIaQ4RUSJsKF1kquYp680eFyJwIjzuRhGpE40he
	 Joy0sUkB0xUp8SjloUckXMZi4Kyn8zk6/FSWVjgojoMXZHFlHxDC7sdL4qOKJU1nXYB/j
	 nCq+D0fpwHeU46jCthCprJOETj8xspWX9ULnEo+rR1kFhoo3NK24J6/yWowhR4qWKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L36cvidtcM0uetUGC0QDays9Sf5G2QqoJSHHcmWOSEM=;
	b=QRHek32D95lyh6Y7Lolib0n4YCB/4diUPi7OLF3nNqyoxDtM2DMPS2Gu6lx7k/yegW07
	 DiDQHFROFO88mIyTjxwOYXKdIE5pUADNC/EW4/GrdABFcifcBnBJQidQERmJodRkPp+di
	 wbC3sG/hCeRLnxuF/tlguOJFg7IfcypSGGLsT4u3kQXJ7NDo/E9dxWquB4dm5gxmdvFRG
	 ouu6XHIu4eWCjrJ38AyM5MG0g+b1+1Jf76R45r9KnZelkS8caemDrG0GcgZXbsBm8FOVC
	 w/9y0vnUViexocAp6ifUK/YGZ+XRelSeUY60a1+BsjoobXUGLfDHfphStNfajfwkfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf8OMm9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACB7606A687;
	Sat,  2 Jan 2027 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf8OMm9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEE61F000E1;
	Sat,  2 Jan 2027 16:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907429;
	bh=L36cvidtcM0uetUGC0QDays9Sf5G2QqoJSHHcmWOSEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nf8OMm9gHDE8OZP16cpLXJvYusjVmK2oqSMx7iPYgzFYewIcHzW1+EBqNg+yQyCnh
	 cEo+OuEBs/Mkeq6dZIBsyXjz7jXPuxx7WYYkd6jcbZgbesQF8ie0IDqY7Y2OANkLC8
	 SQKmaPKDbtkgDcBPQz30DP34tDvki6yoTnEILotr4EEPP/EQDHbKhe3qlHNlomlHNb
	 SnQ0RHRAFiqiIohSKNDc73zDHEyAWtviJl1jvju3XxIA0HXdlbsxWJCJy5ADmBdNjH
	 FXdoJDSEkpWfSxMmAe0KyGdWtseIHPQBBqwCCRqKMLtsR6o8cugnqLu1y7N+mqHTHu
	 YDenN9xNFAF8Q==
From: Sasha Levin <sashal@kernel.org>
To: Yun Wang <arsenova@a7snv.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.12.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Sat,  2 Jan 2027 11:30:06 -0500
Message-ID: <2027-01-01-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101122000.3353833-1-arsenova@a7snv.com>
References: <20270101122000.3353833-1-arsenova@a7snv.com>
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

On Fri, Jan 01, 2027 at 12:20:09PM +0000, Yun Wang wrote:
> These are the backports for 6.12.y, on top of 6.12.124. As you asked, they match the 6.6.y series: ee43bade37c4 ("Bluetooth:
> hci_serdev: serialize flush with transmit work") and 62fd917f6d2d
> ("Bluetooth: hci_serdev: stop write_work before closing the port") are left out, so
> the two races they fix stay open for now. I sent a fix for the hang on hci_nokia to linux-bluetooth [1].

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
