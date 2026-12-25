Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237561;
	b=5I6CpH3KsDE92LdE22R9xGkUtN0c/deZ+S1+ezE61BfstHe9vT/cjbOatJ9LtilBMjJr
	 yteI+qSpEzvap27LJJTJVRBiNjbGLRHeC6urVkG57lWSV2W7Lbn6Jozm0s3qY9WO6wy9+
	 cpHqnE2dA1kToZl/F+BPp2tLkam1zdS3CvnHozsALMcwZPZF0y/ptjF+YzDFak7l46KbX
	 D3k4Ku4QOwvEhLaPNLOdw+lKhDzsK9DjzymufcCUbfI0FVEW63NFvoQPCtZNANBvLLpNQ
	 YfYo8ulUSUw3QgH3FGgL2YIZd8n2TzVqurMFNxLk2ewfKLamvappiQkJNufp1yfOtpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mcilwIuX+zAXEJwq+urQOD65i0+cwzUiHlsA60dczrE=;
	b=OzvP2pNaFgc9uCpKhUBKL/4zV4McvpLW4y3ge7pa/Cewm3O+dcl6gRzvBhxFcsgosrDM
	 xMLpvfEhOEUI7FCp1uZpKln3Kh3n3WhrNulAiDH6hw9C7OBSfxwFL0bx5V8KeWw17XSkr
	 FqQTUS0GRHbhu3GFHfzWsUMhhNOb8V9q3G/5otwfNfZSMpxL4wVB3uaGfqmGRPuMh/D6X
	 MT+TtXTgIMwlYX7VsMCPyyQ05hhMRgiRVRvm/7UsLeFux44Yb2dATozav9U33hj+6894p
	 lUb/Twda5XE3ExbwyrSJA04RMzRpSgSFkNBfL1A7PmDAQtepoVhf7zUhjpj1en3Zlcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqEUV61D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87A4606A31A;
	Fri, 25 Dec 2026 22:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqEUV61D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAAC11F000D9;
	Fri, 25 Dec 2026 22:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237560;
	bh=mcilwIuX+zAXEJwq+urQOD65i0+cwzUiHlsA60dczrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jqEUV61DkAJlCm4ttf6mBGObWyaviYlVJfhRAA82kz5pXqgOKlm6jq2dyXrwWhwZN
	 bMT9UiGyE1wF+rRMMb3IvmwAY/PPrPcDq3rod6fagPSyKBrYBSLufITNZgj6Qk1RZi
	 8H1ndVkfBGd9Sq2BZU6bivi6OxJHarlpDUEULq/tzAmVrgjH2uVrniXcQKdrVgpBFI
	 TmfWvUtJbPMOgXjkahahUHlR587lA+HyoSN8PP3Tk6cz1HiT7caM6tBnMtlwwAYciE
	 4Cnksb/875YvBzZ3g6nGqL1NNYdImyd5l0pea8UilCWY7tZ9R111WjTx/cXbWr9PWh
	 mh5lK+088/gFA==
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
	Zhao Li <enderaoelyther@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Fri, 25 Dec 2026 17:25:48 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224174346.3616894-1-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com>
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

On Thu, Dec 24, 2026 at 05:43:58PM +0000, Yun Wang wrote:
> 6.12.123 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
> hci_uart_unregister_device()"). It fixes the oops I reported, but now
> unbinding hci_uart_qca while the controller setup is still running can
> hang forever. Patch 4 fixes that and needs patches 2 and 3. Patch 1
> keeps hci_qca from writing to the serial port after it is closed; 7.3
> and 6.18 already have it.

Thanks for the backports and the testing.

Patch 2 folds in the hci_serdev.c hunk of 45e28b01e4d0 ("Bluetooth:
hci_qca: Don't use the serdev port after a failed reopen") and leaves
out its hci_qca.c half, so a failed reopen on 6.12 still leaves
HCI_UART_PROTO_READY set on a closed port. 6.18 and 7.3 took that commit
whole, as a dependency of 62fd917f6d2d ("Bluetooth: hci_serdev: stop
write_work before closing the port").

Could you send a v2 of the 6.12 series that takes the hci_qca commit
whole first, instead of folding its hunk into patch 2?

The 6.6 and 6.1 series wait for the 6.12 v2, since newer trees go first.
No need to resend them unless you change them.

I also queued 54334774f6fa ("Bluetooth: hci_serdev: serialize receive
callbacks with protocol teardown") for 6.12, 6.6 and 6.1. It touches
hci_uart_receive_buf() only, so your v2 can sit on top of it or beside
it.

-- 
Thanks,
Sasha
