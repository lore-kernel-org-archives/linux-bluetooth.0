Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=cNGxX1UecRsbCcJhFNpdecGhdVez4Q85Jz/bUXSSAc9aALI6x6VXQa0RoXxmUtdrAClS
	 Hi3z8yTfTjAW4hHOSoj3UDbJ9+Ke4aP40oxv6Y6xmTtHP1VAJ9X8MmHauTCLePih07z++
	 6QpJPBgczuBwAAbubdT/NYhBm9Hy0SeZOPh0didpZqKX32nz64BudjBNQwB6JrlEsMaiQ
	 puFuh+wZaryA9rs9wg24b1RL7HovRIyytlK39Eo82f5UW3v8LsqD3a6bKE6jiVvbuZXAb
	 MP4WvGDCpJMvOzkP5Ni+bnSb/Ti+SQk8VHv1aD8NHhJAs9DtYcsdKd4pPt4llKTpD2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DLEO4Bn8hhNb9eglvdS7ZN/YGzoEDRRVXdLSc0ysnNA=;
	b=LfvZSGEB61SgQwivijiPVzn1z4yRrvCKq1eP72gf7iXscVPDaiPeXORcA9lrB6Me9Wxo
	 TQdxWsNdr9Zzh1jdiGZHq0FKwSqHkFNgRnKxLwUGb3oaY9vPvGzkFkMrjBS8EX3J8Kiwd
	 QECMsiPn0Ivetx1+2DNuFvDfOSPC1NNL42LmL6gpAd1P12XaTk7Ty4g0d7CzZkn9Yktcd
	 XKC+TyZ5sx3oafMMBRrUZVk7GRcaZl3k3pfU0NeKzN80Mx7PLP3NYOkr/DRaUtyi/PNxz
	 8nZEQeaD73l4K3Z7S9u26hqMciPddcT8/QOkysKb0Tg1zLaOe4N5Z0DIQCN0ehTk+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dmdkJ/cq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABBE6073947;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmdkJ/cq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 638961F02833;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=DLEO4Bn8hhNb9eglvdS7ZN/YGzoEDRRVXdLSc0ysnNA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dmdkJ/cqctMkwu1nfOAAXupjOOeg+OSzVag1Xei8RKpb/MZi2od6CJMYXWpSPVa9c
	 hnWFvxQh7CbvKZrLkDKh10Edd/SaaHDb0QLQOzXNFQRj9XejHCjm7wt4aFu2TH3xop
	 /vA77y6x5GEbBgI70kdn4TFwEcUA/C3X/9PdmgQDXh3eyo5y1nGHFJsYQHfk0ThIrD
	 +0na9xebHD2lDBoYvctDHM6G7nwN87X1lXBhH0yVlbRSVwA0qLNeWKU8XDiudeKgKJ
	 w0f+X64Fw2YJFoFH9q/MT005M0Svkft6/bREQ+rsyFjCLX40tOdh7erlzRn1MRM01S
	 s6KFOhHz937Hg==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>, stable@vger.kernel.org, 
	"Ye He stable @ vger . kernel . org" <ye.he@amlogic.com>, linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Yang Li <yang.li@amlogic.com>
Subject: Re: [PATCH] Bluetooth: hci_aml: initialize aml_dev_data earlier in
 probe
Message-ID: <20261214-industrious-meek-spaniel-9fb1fb@quoll>
References: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Disposition: inline
In-Reply-To: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:20:54 +0800, Yuanfu Xie wrote:
> aml_serdev_probe() publishes the HCI device with hci_uart_register_device()
> before assigning amldev->aml_dev_data.  hci_uart_register_device() calls
> hci_register_dev(), which queues the power_on work before returning, so
> aml_setup() can run on the req_workqueue while the probe thread is still
> inside hci_uart_register_device() and aml_dev_data is still NULL.
> 
> aml_setup() reaches aml_download_firmware(), which dereferences
> amldev->aml_dev_data->iccm_offset with no NULL check once
> request_firmware() has succeeded and the firmware passes the minimum
> header size check (sizeof(struct aml_fw_len)), and crashes.  Trace
> from an unmodified v7.3 kernel with KASAN and lockdep, triggered by
> binding the driver to a stub serdev device:
> 
>   BUG: KASAN: null-ptr-deref in aml_setup+0x37f/0xa80 [hci_uart]
>   Read of size 4 at addr 0000000000000000 by task kworker/u9:0/82
> 
>   Workqueue: hci0 hci_power_on [bluetooth]
>   Call Trace:
>    aml_setup+0x37f/0xa80 [hci_uart]
>    hci_dev_open_sync+0x23b/0xf60 [bluetooth]
>    hci_power_on+0xb6/0x390 [bluetooth]
>    process_one_work+0x59e/0xd00
> 
> Move the device_get_match_data() assignment ahead of
> hci_uart_register_device().  It only depends on the serdev device, which is
> already set up at that point, and the error path after
> hci_uart_register_device() is unchanged.
> 
> Fixes: 37bac77e4649 ("Bluetooth: hci_uart: Add support for Amlogic HCI UART")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/bluetooth/hci_aml.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested with an out-of-tree hci_uart build against a stub serdev device
> that presents the amlogic,w155s2-bt compatible, on a v7.3 forensic
> kernel with KASAN and lockdep; a test kretprobe module busy-waited
> 10 s in the return path of hci_register_dev() to hold the race window
> open (naturally it is microseconds wide; the unaided window was not
> tried).  On the unmodified driver the NULL dereference above was hit
> in 4/4 runs.  With this change applied, the same run showed no crash
> and the serdev device bound; the minimal 16-byte test firmware was
> then rejected by aml_download_firmware()'s length checks, so the full
> bring-up was not exercised (1/1 run).  On torvalds/master b83b037f934e
> only git am and checkpatch.pl were run.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




