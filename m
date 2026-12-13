Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154433;
	b=5j2MXYO1m/XHofmIAuG7jSM0by4v0avyTkgwIw9bX0VDPOAviEqvPFDrnyn8TCaGSTnN
	 NXlu3BvOgWCwlBUfE6TUf9wmi3SKAPy0/J16L03Xp9NIW8/59y1IbxSaPkOJUB661tKN8
	 F1DILKRpbKQufAoWoQH7INIvEo//dy222OQ/8xa8JaT8EP6xX63GiCNaflHk1FwyG0bph
	 ufl5miFXt0Jo1Ca9aijZMYTWPI/iWYHOYvNP7V9VwBC5jFy6vtxYldwvKGUpOmdHE3VeE
	 XIN4PKiDbqMIqSAFG2UoGsMCGhFBU+jbkfBkvyNiLyag5d0oGygRR2N49P37gXn+Cig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154433;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zQGJX9lIdA3wFBIIvlEtcf0pRxMNBzt4JYXykAuU4dw=;
	b=wmI4SAiFN9rYfZRc6KGhfcZsw8ZCB7R4kglsv87eYu0IqfzWRBHUNSqjjOOd96ysscQT
	 Tig3wOh0cUE5d0f4bjGk6aaq9N3I77JNdr+LWs1dh2BWtCl54A/jwmM6PdGhI8ie94whG
	 Gfpd9RTN8uR/8z7vBHhiLW/LXzAf86JEpur79DXBN0aTUFYvd2z6QM7b+y67Dn4y1gdm4
	 DFZBDtRUqu+5IWTVMD8bZK36SyKKKZlIVK6MNxpdhhnEAO0U2QFi34WYQWy008V1ouJhc
	 bTZk4ZaWrpPSbIeVzs7D1DG9lpp7IS0ezqdhzJjOisRYP29UOdpiD9Lcslhz+/gbwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPcs6Gw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDEB606A327;
	Sun, 13 Dec 2026 09:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPcs6Gw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC5D1F01568;
	Sun, 13 Dec 2026 09:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797154432;
	bh=zQGJX9lIdA3wFBIIvlEtcf0pRxMNBzt4JYXykAuU4dw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yPcs6Gw9Y3+Bl65zaZL62PLxlzx+l+BxI8ua2p7Ph97XdxjL2yvPqdSPUKpIkhw6z
	 mNsRnZRbJTbQEnWOrSOddqzFKHmSzSkbqGHIf6iUYyqlGNLBdEtaiqDPQSnInO5M0m
	 HsMxQpBc0m/hH0SeWmmj/UAy/IyFUnbT6XTOeR40=
Date: Sun, 13 Dec 2026 10:33:46 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yun Wang <arsenova@a7snv.com>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on
 unbind; please backport 21139b3ac62a
Message-ID: <2026121306-trickle-frighten-eea2@gregkh>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com>

On Sat, Dec 12, 2026 at 06:47:24PM +0000, Yun Wang wrote:
> Hi,
> 
> eeca795cec6d ("Bluetooth: hci_qca: fix use-after-free in ibs debugfs
> files") carries Cc: stable and was backported, but the commit its
> cleanup relies on was not. On the stable trees, unbinding a QCA serdev
> Bluetooth controller now oopses in qca_close(). Seen on v7.3.7:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000098
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   CPU: 6 UID: 0 PID: 6070 Comm: bash Tainted: G        W           7.3.7-sdm845-omamobile #1-omamobile PREEMPT
>   Hardware name: OnePlus 6 (DT)
>   pc : down_write+0x38/0xac
>   lr : __simple_recursive_removal+0x6c/0x1cc
>   Call trace:
>    down_write+0x38/0xac (P)
>    __simple_recursive_removal+0x6c/0x1cc
>    simple_recursive_removal+0x20/0x30
>    debugfs_remove+0x68/0x90
>    qca_close+0xd8/0x130 [hci_uart]
>    hci_uart_unregister_device+0x74/0xd4 [hci_uart]
>    qca_serdev_remove+0x54/0x6c [hci_uart]
>    serdev_drv_remove+0x40/0x54
>    device_release_driver_internal+0x18c/0x304
>    device_driver_detach+0x24/0x38
>    unbind_store+0xd0/0x104
>    drv_attr_store+0x48/0x64
>    sysfs_kf_write+0xa4/0xcc
>    kernfs_fop_write_iter+0x108/0x1ac
>    vfs_write+0x2c4/0x488
>    ...
> 
> By the code: hci_uart_unregister_device() in these trees calls
> hci_free_dev() before hu->proto->close(). The last put releases the
> hci_dev, and its release (hci_release_dev(), hci_cleanup_dev() on
> 5.10.y) removes hdev->debugfs recursively, with the "ibs" directory
> that qca_debugfs_init() created in it. qca_close() then hands the
> dentry it kept for "ibs" to debugfs_remove_recursive().
> 
> Mainline is not affected: 21139b3ac62a ("Bluetooth: hci_serdev: Fix
> use-after-free in hci_uart_unregister_device()") closes the protocol
> before freeing the hci_dev, but it has no Fixes: or Cc: stable tag, so
> it was not picked up.
> 
> Please apply to the stable trees that have eeca795cec6d:
> 
>   21139b3ac62ab1599d22e5b33cf571f9ea4193cf
>   Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()
> 
> What I checked:
> 
> - The oops above, once, on a OnePlus 6 (SDM845, WCN3990 on serdev),
>   from "echo serial0-0 > /sys/bus/serial/drivers/hci_uart_qca/unbind",
>   after the controller's setup had failed ("QCA TLV with error stat
>   0x0 rtype 0x4 (0x5)"). The kernel is a v7.3.7-based SDM845 tree;
>   its drivers/bluetooth/hci_qca.c, drivers/bluetooth/hci_serdev.c and
>   net/bluetooth/hci_core.c are identical to v7.3.7's. By the code, any
>   unbind or removal of hci_uart once qca_setup() has created "ibs"
>   takes the same path, whether the setup succeeded or not.
> - v5.10.276, v5.15.227, v6.1.194, v6.6.164, v6.12.121, v6.18.67 and
>   v7.3.8 all have eeca795cec6d and still call hci_free_dev() before
>   hu->proto->close() (read, not run).
> - 21139b3ac62a applies cleanly to hci_serdev.c of each of those seven
>   tags (patch only, not built or run). I have not run it on the phone
>   yet; I can test it on 7.3.y and report back.
> 
> This was found and analysed with the help of an AI assistant (Claude);
> the oops is from my own phone.

5.10.y and 5.15.y are end-of-life.  Please fix up your llm and do this
correctly by sending us the tested backported patch.

thanks,

greg k-h
