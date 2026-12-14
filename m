Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=DHXHUPFofEX5+2zriUHv3nNRWFhzAEj8WtEyUFNHPa4B4uwzMvPNSRhenk5R9c/hTBqx
	 H4Jhxl4jyN1zdcd9lbKsqAAW98CugMa56CeQFHdQVT4BJ8dOpjCTTMkkaAg0i/NFlsukK
	 7CEnrYYvkK2oib/0IDs4Lh6noiGNFNK2RFEZnfxswzc++g2ijeoBWpYlOCfk2GzKkGuMr
	 NLViX+pSticmeqhKomAm55BRIVsRtUCrMyZ0cp0m5dn0H5ZS/3QakO1oUk/qMrwM3mcnA
	 zFKF+PWNmC0ho8m53S1T/ibQQViahXVqoH5xCDUKJepGHLY3ppw11ziUWqL9GDnOO9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GoPdGuByAk5k8Qq96+PClBwALOnnl5F6Co4Bb8tB8jI=;
	b=bfLAlx3f9aGYbdss3OyqHSFB7HJ5IsudOGhxRFVj0mPr1kIXFDPqyM/vouXpcZTsVvVH
	 hhZ944uTC6oq05I/ncaAmh5FoLZpSkc/S66t0L/B45NA8j9NmzVRf9OfvcWPRu5umC6SK
	 ZV7iNMg7Y/gvcgV79FtnrUCjFvwvI6U5O1u0fKT0WoVh9L6MDMWAuqDRPVbWD97qj0w+s
	 ZzZlUxQWpetdhdOF+sW285mbB6gBT3e4lbnrnLI98P5b6Snh8IBKaDyorzJx/FkfJVTrP
	 Wvj46AGePQ1kNTGHxZuWWoa/9Yg0YjWhQAwfBini2xup7vuiZssTXmasMutBZiCFwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Va1cW2/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04C8607238D;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Va1cW2/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD8C1F02822;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=GoPdGuByAk5k8Qq96+PClBwALOnnl5F6Co4Bb8tB8jI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Va1cW2/NwdNyjRPy01VYcdQTRLDmpY6x9rtOniqfQMPSw5q6xC6fU3sO6pEmf6lu/
	 PZ+alGiZSdbXjL7KKkL+sHglH54DMcRPs11O9FCKTVDgB9EQJ+0ed2RCwjnrdPz/vN
	 ALgZcqLCgWqpkbaklwKDoNy9qtlEoTa2yOGnEdpEdVauvOqHFsaI6T3UGxlEHjr4JS
	 GJE+bZyl2/RgqWk9rcqLEST21/mqARCvv1hKu93mqHy6m+8uyEhi8FKiE2SQoKEb3N
	 K8mVBoAGRZv/MXkXgzLkWAcEO3Y2/ooghr6ufDvtYYK9iMVot0rnVZT0h0x+I1y4/t
	 Jy1N40bHClINg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, David Vrabel <david.vrabel@csr.com>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: btsdio: set drvdata before hci_register_dev()
Message-ID: <20261214-umber-wildcat-of-renovation-b0cbe8@quoll>
References: <20261212073940.3135841-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073940.3135841-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:39:39 +0800, Yuanfu Xie wrote:
> btsdio_probe() publishes the HCI device with hci_register_dev()
> (drivers/bluetooth/btsdio.c:332) before sdio_set_drvdata() stores the
> driver data on the SDIO function (:338).  As soon as hci_register_dev()
> adds the device it queues the power_on work item, which calls
> btsdio_open() -> sdio_claim_irq() and enables SDIO interrupt delivery.
> If an SDIO interrupt is dispatched in that window, btsdio_interrupt()
> (btsdio.c:167) reads the driver data with sdio_get_drvdata(), gets
> NULL, and dereferences it: the first load of data->func in the inlined
> btsdio_rx_packet() reads offset 8 of a NULL pointer, and the kernel
> oopses.
> 
> Move sdio_set_drvdata() ahead of hci_register_dev().  Clear it again on
> the hci_register_dev() failure path, before hci_free_dev(), so that the
> function does not keep a stale driver-data pointer to the
> devres-managed btsdio_data after a failed probe.
> 
> Fixes: ddbaf13e3609 ("[Bluetooth] Add generic driver for Bluetooth SDIO devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Trace from a v7.3 KASAN test kernel with an unmodified btsdio module
> and a virtual SDIO function provided by a test module.  The natural
> window between the two calls is a few instructions; the test module
> held the probe thread for 1 s right after hci_register_dev() with a
> kprobe.  The trace below is from a run in which the natural
> ksdioirqd/mmc0 SDIO IRQ thread dispatched btsdio_interrupt() inside
> that window:
> 
>  BUG: KASAN: null-ptr-deref in btsdio_interrupt+0xe3/0x280 [btsdio]
>  Read of size 8 at addr 0000000000000008 by task ksdioirqd/mmc0/86
> 
>  CPU: 1 UID: 0 PID: 86 Comm: ksdioirqd/mmc0 Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Tainted: [O]=OOT_MODULE
>  Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
>  Call Trace:
>   <TASK>
>   dump_stack_lvl+0x68/0xa0
>   kasan_report+0x96/0xd0
>   ? btsdio_interrupt+0xe3/0x280 [btsdio]
>   btsdio_interrupt+0xe3/0x280 [btsdio]
>   ? __pfx_btsdio_interrupt+0x10/0x10 [btsdio]
>   ? __pm_runtime_resume+0x61/0xc0
>   ? __mmc_claim_host+0x22d/0x440
>   ? __mmc_claim_host+0x3b1/0x440
>   ? __mmc_claim_host+0x128/0x440
>   process_sdio_pending_irqs+0x1d3/0x300
>   ? __pfx_process_sdio_pending_irqs+0x10/0x10
>   ? __pfx_default_wake_function+0x10/0x10
>   ? lock_release+0xc9/0x290
>   ? __pfx_sdio_irq_thread+0x10/0x10
>   sdio_irq_thread+0x19d/0x300
>   ? __pfx_sdio_irq_thread+0x10/0x10
>   kthread+0x1dc/0x220
>   ? kthread+0xcb/0x220
>   ? __pfx_kthread+0x10/0x10
>   ret_from_fork+0x3ca/0x530
>   ? __pfx_ret_from_fork+0x10/0x10
>   ? __switch_to+0x2c4/0x6c0
>   ? __pfx_kthread+0x10/0x10
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  ==================================================================
>  Disabling lock debugging due to kernel taint
>  BUG: kernel NULL pointer dereference, address: 0000000000000008
>  #PF: supervisor read access in kernel mode
>  #PF: error_code(0x0000) - not-present page
>  PGD a442067 P4D a442067 PUD a63a067 PMD 0
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Tested in a QEMU guest on that kernel: with the unmodified driver this
> setup produced the report above in 4 of 7 runs; the other 3 runs did
> not land a dispatch inside the window (one was aborted by an early bug
> in the test environment before the interrupt was ever enabled; in one
> the test thread never observed the registered interrupt handler before
> the probe resumed; in the last one the dispatch was still waiting for
> the SDIO host lock when the probe resumed).  Three of the four hits
> were dispatched by the test thread and the fourth (the trace above) by
> the natural ksdioirqd/mmc0 SDIO IRQ thread.  With this patch applied, the
> runs whose trigger landed in the window completed without the null
> deref (one fully clean run; two earlier runs showed only warnings
> caused by an early bug in the test environment itself).  Both driver
> builds are warning-free with W=1; checkpatch.pl --strict reports only
> the missing Signed-off-by, which is added before sending.  Applied on
> top of b83b037f934e (torvalds/master, 2026-12-08) with git am.
> 
> A reproducer is available privately on request.
>  drivers/bluetooth/btsdio.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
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




