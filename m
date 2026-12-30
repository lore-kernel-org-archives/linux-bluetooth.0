Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663504;
	b=2rjDIpSRqv4pa/RQ3lRy6rvnjJCEjRFtW5uZm4/H7JmULshuAYyfO0O5IB7sf058mjDy
	 W9ce03Fbq3709+Qspy0+bcxcSFU2KoqSFaC6ePv1nV3mVF89z4XEVT3EeH9lhUWPa0vpC
	 pVNRMQtrR+KpRd9ZQZHLYTC0H9yxJ7HVaNP1DdD6TRJMoBjG9liSmjIc37pkR0Ec8rm0v
	 fh0TuxnjB0VrlzM6vtp9Svj4yYmteOV9QMs82593zAAApwAsn7tsFF68Y8gCZFQg4QMp/
	 pLSIdrUSlfAu7MrrezBUg6/3l1uLwSt0Axz/iSwaOjy0f8VHa2qp+jigt+Y//ntYL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iolhbONClF8QxC6Wcdtq1/xltgDFfsjtw6cUb70EWu0=;
	b=QINI+qEX7SOp2kbpNTWKVK2ew92FwQFpMrWj77LobrWcj0FGIvNUeVm4IRqKi8Ud4Iet
	 a3QH2+lNSrdDe680bRNb0SQv8KIjBFQ/l+7IqUJjrYJyIV/9bI0jbFyhIaMwPUPOJ7l5H
	 H4c0+5wRbWFc9uhQRMlHc5aKNqcJN3Neb7F5OhFKgucnblJBSzWrs2I10s0FO7WfbLThV
	 mJjmUm/U0D72de+vb+XlauILp5UUaTN+0+3szZhAAQqn4/NVEV886f21FlG6HfDxgG8g0
	 4Az2QTubSsinMKgrTTkbODLskX6bUK7XvMC47SP/+N7L23/wgnEgZwIdMK9ltyDquNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JWa/oRQd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F86606A31F;
	Wed, 30 Dec 2026 20:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWa/oRQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFA71F000DA;
	Wed, 30 Dec 2026 20:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663504;
	bh=iolhbONClF8QxC6Wcdtq1/xltgDFfsjtw6cUb70EWu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JWa/oRQd1pTWSBUX+D//xzg3bAf9lSr6BCpoLfHr5v+2Ur2byXuOVGiDX2WEIB4g3
	 Qy2Cw2xVaUeQkx6NMpitvplSCcaRNRyL70k1D0XsnJDGWlMLt2s/d8EQsofnXTgYIR
	 w16FRvIIO75VN1kKBJjWzmhyPqWv4QBEI8930p1wvpSwy6M1TeGxqZdmzpjSyRKIkR
	 lPPKi/HqfQzC4p2ZMcGFiD0zf+4ec/xc1F7tZdlkJwh6hr6EY5efI6+W852S2JXF18
	 8YUFBSoCefGnHeDPEEdRcT/dC9WE1W8B2VGh8VEy3a2nzZqiVvrAfztOVXnFd7NUh3
	 TRd0qUlg74Ibw==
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
	Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.12.y v2 0/5] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Wed, 30 Dec 2026 15:44:33 -0500
Message-ID: <2026-12-30-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com>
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

On Sun, Dec 27, 2026 at 07:13:04PM +0000, Yun Wang wrote:
> I reproduced it, and the problem is real. When the controller stops
> taking data, close and reset hang on mainline (19ccdec18fd3) and on
> 6.12.123 with my v2.

Thanks for reproducing it.

> A small change to patch 3 removes it, and I'll send v3 of both series
> with that if you'd like.

Yes please, and a v3 for 6.12 as well. I'm not taking the v2 series as
they are.

For 6.12, please use the form of the 6.6 series, without these two:

  ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit work")
  62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the port")

and with the fix for the HCI_UNREGISTER race in the last patch, as on 6.6
and 6.1. 6.12 can get those two once the hang is fixed upstream.

Could you also report the hang to linux-bluetooth with your reproducer,
or send a fix there?

-- 
Thanks,
Sasha
