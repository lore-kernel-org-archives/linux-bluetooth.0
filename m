Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083696;
	b=jhgaZbBHiRpPWDIcdlJcCqpt+5jGwiD6cGkCM9sB+RoF1UmTem5Cjg4fGhRTLWiiv0El
	 Qq9LxJ5cUwrFwoabt6BZlYF5ZTf44QlmPN0OgkeC416QioxGgBWMktZu8cchy+m1WXmvn
	 Lolcn9RNEc3aNGjUtel9rUe7CARNUzaICLjw/RGxI13Q9f9DCvrBeCiKAFwM7EK5/J+67
	 cu1DJoVvXlwO2EheIiLsmIM3GuP98II+xQU/P11J6uqA+HikfXFxw0FP7T+ofn2UPwJjX
	 1uGuwN6fkkLcI8PxVta6FEoco0L1XuKIbE3U5CUfJXQtWRCYcFLlaCUvdvdQrEJwO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xRpu5MCqmyqPXVGcbIR3AMzei3qowz+deoouJmLDUVc=;
	b=3rdS407jRkYGJrZlLFRl46ZCLkdq/DdbzXG0Fthd6twz4Q3MgfQtGiM7/KpH7d73SIms
	 cy/ag7qOCXSr8r8IwrPab6LxZ49MuikSuSxazLq2KDaqHrogl8lhzRs4G9nyK4+6Oflh8
	 fC+kylJZU2+7HTUhJg/8S15bcv1KMLmej93aYyqzWzXy9DHfGJc8PlZwZ0C2cSM2q2BDH
	 jJqt8Dj4WqCW6/3YhqaHy6qFJMHwliBN7+u1H4+xZ0yt3Ns6jeAbq3EO8nyaub650+tWd
	 s+bHqU6cL2apq+sO/GviMLICNCAFJR3I1jsVI8DrqN4GXt32XNh6ZDlBUoeAFHG/BJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsoYFhLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F4606A33C;
	Thu, 24 Dec 2026 03:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsoYFhLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81281F000DC;
	Thu, 24 Dec 2026 03:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083696;
	bh=xRpu5MCqmyqPXVGcbIR3AMzei3qowz+deoouJmLDUVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsoYFhLRWSuRSc7684d4kdB+JBhzUM5CSR4dC3kwbcWayoetYnhTp5/J862V17qlM
	 sIdoI7+Ss+1J0yILoebMKmqe6yOuHtGovUXdMEAjNX2FN2/kcs0cgGf5XGqO0s+Li8
	 T7dYtPXef3+lAY3mZqtgREguOwdN/vMe2oa7Aeax4+Gu5iITgg0/YkKDTChkiAjC7t
	 aXD1R7DMEd2jtqqWfhLe0wIOHaipLffsfm4wgUon4Z7TR9ddxKkZb4ML5sQ37FxEcF
	 ZhHgdVbzD2+PBDmY16bsrza5PCFUQ6NdM6wrjO7pc7FVQceXm/skEqsFlkSMhCIlSp
	 9fjClH/sP+e/A==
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
Date: Wed, 23 Dec 2026 22:41:24 -0500
Message-ID: <2026-12-23-1-daily-reply-0005@kernel.org>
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

On Tue, Dec 15, 2026 at 11:51:14AM +0000, Yun Wang wrote:
> The follow-up is 0b70f26a31f3 ("Bluetooth: hci_serdev: Unregister HCI
> before freeing the TX buffer"), tagged Fixes: 21139b3ac62a and
> Cc: stable. It is in the bluetooth pull request of December 7, but I do
> not see it in Linus's tree yet. It does not apply to the stable trees as
> is.

It is in mainline now, and I queued it for 7.4, 7.3 and 6.18. Those three
already have 45e28b01e4d0 ("Bluetooth: hci_qca: Don't use the serdev port
after a failed reopen"), ee43bade37c4 ("Bluetooth: hci_serdev: serialize
flush with transmit work") and 62fd917f6d2d ("Bluetooth: hci_serdev: stop
write_work before closing the port"), so it goes in there as it is.

> - 7.3, 6.18, 6.12: these three, in this order:
>     ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit
>     work")
>     62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing
>     the port")
>     0b70f26a31f3 (the follow-up)
> - 6.6, 6.1: only 0b70f26a31f3, adapted. The other two need
>   disable_work(), which these trees do not have.
> - 6.12, 6.6, 6.1: also 4e93c65f8782 ("Bluetooth: hci_qca: Do not write to
>   the serial port after it is closed"), which 7.3 and 6.18 already have.

On 6.12, 6.6 and 6.1 it still conflicts, since they lack those
prerequisites. Could you send the backports you tested for them: all four
for 6.12, and the adapted follow-up plus the hci_qca patch for 6.6 and
6.1?

-- 
Thanks,
Sasha
