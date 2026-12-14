Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=wtydbfT8dthMSOT1EE4arwtguxpH/RqypcVvuP16/rPhsmyqYbzTKaGbXTp0MMFE17+1
	 9D52hZNFwkYBXyjx4o+XLkrAIlcDBHgKlShGaEG7rvzRiAxOpmaRvHULNRaz3qhgTfz92
	 KufvqXstugBPIh2GVXJq2KJMaHVRUUeRO99MsHg+R52whBcu40vQyTkj64AxcYkydn7U0
	 ml2jTW5JsY3jaTe+eI5cves8wTsbbcD6dg+dM90VEnms39djCFm4WsEJSZSVIZkDASn/o
	 Z3Dp76de7bug5GUyDxJ6IQTFfRqLV8rtQDEApEIQqUGJWunq0Xi03vfzSpSmHDXjyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c3Qn1fD8/W5KAG1K+3Irgq3SXYhNkINb1IEyTGbQOVA=;
	b=z8Bxcz2zW7l8rFXbg7uZkQ3BTIvwQ2D54uyPWsrcgfs/sncWlqvb1kxku0yNnn5q8jKS
	 JtPJOgcp1mj5zscVfdr22yal3/C3ZH82vbWliDm+N4gKBlLfZ6dwXi0DKWNvWNtpb/3IC
	 BqBmIZupgrHiN3pAPSRvpRTW3Awoe0zwYKk+8v+MozixtqPaYgfEQWgVLmeuIANPCs0xX
	 uWOvfBqlRlQDahnoX1j9e6LUoUlJt08qMd0YbKn7XlXvuzNBX0Lvz2pTJmteK8kjumwQC
	 AmMvbUEOqz7iiRIiNpgUjTSeVBh960rbbXNcNy4O5Otk5v4jJvD/x/RKRhsEaOepRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aURjrtOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65559606C822;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aURjrtOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72DB1F01577;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=c3Qn1fD8/W5KAG1K+3Irgq3SXYhNkINb1IEyTGbQOVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aURjrtOv92PnJs9okXJrmTqEjT73UYFYA+Qaa7uZe72Ly0JRBuXTZ7gjd8HjE6HsE
	 p5EUsUdm6nB4w0Mo5NbLiC500JxGXxTYwJlRkfcnfdYCA+JbM20GYIJjAiWy9SJZPV
	 qD5VJbPKirZY/3CJbBsoFdeTibKnpO9tFIhAfSGqaMhZxUuBPbDJIE47rktfXR7c1i
	 w7MK73BIRUfQxglj0YOawKSRg5kd7EWV2DnCv6H0MVwMZDrqunZqwsir6UJcAJlTDQ
	 8VjZTD4S7LCRH96PwIDun9XkGiGdU1txiS8rzPbpNX9qtMZiUFQgbT8lmKqT4OBWIY
	 9enXQyT88CB5Q==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Alex Zhou <alex.zhou@nxp.com>, 
	Amitkumar Karwar <amitkumar.karwar@nxp.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Neeraj Kale <neeraj.sanjaykale@nxp.com>, 
	Song Xue <song.xue_1@nxp.com>
Subject: Re: [PATCH] Bluetooth: btnxpuart: set up power save before
 registering the HCI device
Message-ID: <20261214-huge-sensible-frog-e29cb6@quoll>
References: <20261212041846.2913522-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212041846.2913522-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:18:45 +0800, Yuanfu Xie wrote:
> nxp_serdev_probe() calls hci_register_dev() before ps_setup().
> hci_register_dev() queues the power_on work
> (queue_work(hdev->req_workqueue, &hdev->power_on)), so the open ->
> setup chain starts on a workqueue before the probe thread has returned:
> hci_init_sync() sends the first command (HCI Reset), nxp_enqueue()
> queues its skb for btnxpuart_tx_work, and btnxpuart_tx_work() calls
> ps_wakeup(), which takes mutex_lock(&psdata->ps_lock) while ps_setup()
> -- which does the mutex_init(), INIT_WORK() and timer_setup() for
> psdata -- has not run yet. nxpdev comes from devm_kzalloc(), so the
> mutex is all-zero.
> 
> With CONFIG_DEBUG_MUTEXES this hits
> DEBUG_LOCKS_WARN_ON(lock->magic != lock) at
> kernel/locking/mutex.c:625 from btnxpuart_tx_work. Without it nothing
> warns: ps_wakeup() -- which has no guard on this path -- simply takes a
> mutex that mutex_init() has never run on, so the driver's power-save
> locking is not established. The natural window is about 1 s (the first
> command goes out after nxp_check_boot_sign()'s 1 s boot-signature
> timeout); the trace below was taken with a test kretprobe that delayed
> the return of hci_register_dev() by 8 s:
> 
>  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>  WARNING: kernel/locking/mutex.c:625 at __mutex_lock
>  Workqueue: events btnxpuart_tx_work [btnxpuart]
>  Call Trace:
>   <TASK>
>   btnxpuart_tx_work+0x4d/0x1f0 [btnxpuart]
>   process_one_work+0x59e/0xd00
>   worker_thread+0x30f/0x5b0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Move ps_setup() before hci_register_dev(). ps_setup() only uses nxpdev,
> hdev (allocated earlier by hci_alloc_dev()), the serdev device and OF
> properties, all available before registration. On failure before
> registration there is nothing to unregister, so the new
> probe_fail_cleanup label runs ps_cleanup() and then the common
> probe_fail path (reset_control_assert() and hci_free_dev()); a
> hci_register_dev() failure takes the same route.
> 
> Fixes: e4db90e4eb8d ("Bluetooth: btnxpuart: Resolve TX timeout error in power save stress test")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/bluetooth/btnxpuart.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 test kernel with KASAN, lockdep and
> CONFIG_DEBUG_MUTEXES (CONFIG_BT disabled; the bluetooth core was built
> out-of-tree from the same v7.3 source), with the btnxpuart module built
> from an unmodified v7.3 source and bound to a stubbed serdev controller;
> a test kretprobe delayed the return of hci_register_dev() by 8 s so the
> power_on work ran within that window, producing the report above in 3/3
> runs.  With this patch applied the same test gave no report in 1/1 run
> and probe completed normally.  The order is unchanged on
> torvalds/master e844957d87c06463, where the patch applies.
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




