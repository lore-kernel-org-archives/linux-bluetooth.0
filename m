Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749211;
	b=Gju2t327FuExmugjekO+roPAJ38m2dFXiBaaatwa1EsZQvL3HJcVDRY6Tx3PzjcyM9Kk
	 2Eb1RiAp7oeqEfLMPKjQM/Tir6LElX8dcV1qlZKvUhOXfBCB3iyhCCgRB7LrAp3sYiRND
	 5m+2IDk9TXd82h+SJwyiPS72Lbi+PHh2mEmh7m5wF9rThz8ncD5matXt7ZJQY2hbH/HzU
	 /MbeMZmqYYMrBPqwtw0NrBsw9lR1jTE4uk3YXhhvFD79uvMA0PjS7ccxYw2s3m5MVyBbF
	 Lk5PcRPWlqpATw5YyUw4Aujx2fOUonxDIhbX0p35GlricrjR9630PIAaXhNY03bnTXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MPixeY1SEMqgi5FE8yxKCKAxE2tyW0yoBPgRxgkGMiM=;
	b=f/n5VnmYBxY60PhjyziRlr1wl+GxzsXhgD5JLgKayLLlEHZBdVQPnqoqF0OwCHtujxe4
	 Z+LVAw0iNb6SrvFfZC0flRNmJhRRcV24nWD5jkaNrzCskAzYL5Txh65GPPjHsKzaRWIOo
	 yLTl4YzdXdXb7YicWodY52fXZcVrmgiU0zsvdPNEKJ4e8J5v4niNAJkcWH+KFaWYq57ja
	 XnbYjCK7uW27eT7nCY/VWh7LovJppxYrw9qlX2MxzLQSukd24ivyjHrpgtLAKbPk8SGv+
	 6O1y8YxJSwPqcBwksLxfzDmIsD02r8/4Y/oqkXu/SEjDh3o9yrTjB2pVlQwlPTk4lIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAMUtBn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EA1606A32F;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAMUtBn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13501F00A07;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749211;
	bh=MPixeY1SEMqgi5FE8yxKCKAxE2tyW0yoBPgRxgkGMiM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iAMUtBn1Msmapwmc4rUtjnMbkVqzB2rd9myIVtzZv8hG9mVWLSpbqtUAPI3IG2GV3
	 1f9LDD6G6umvByJMMhUDOpiiklkLILL7FJjOT7J8dS8JLhljl/scrnxySiA7dizE0p
	 VXv3n/HwhtnqucKvwgfD+U1LeZQA5bNVnzCvyCB8dXXJBUK7Uxbt/i9c4gX3WuSi+S
	 yRnU5gNa910GlIpdmjuCATVHaOm7DWgSr+HsWh0DxqZdqqPfMogztebzyKW479qo/H
	 xmFMadJaVjXxeH2Dqx73d1U+WWAYiRO62f7fsHD8EjRGyssVFpdl1R7qD7miYNEJj4
	 ZsUzZFrFdxSSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AAE3808236;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH v2 0/8] Bluetooth: Fix 8 critical and high bugs across
 6lowpan
 and HCI drivers
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674921015.1324336.17741084905133939596.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:10 +0000
References: <20261208115641.3436920-1-lee@kernel.org>
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, pzalewski@thegoodpenguin.co.uk,
 abhishekpandit@chromium.org, alex.aring@gmail.com, abo@medichon.fr,
 brgl@kernel.org, chandrashekar.devegowda@intel.com, chris.lu@mediatek.com,
 glennrubenbakke@nordicsemi.no, johannes.goede@oss.qualcomm.com,
 tedd.an@intel.com, jukka.rissanen@linux.intel.com, kiran.k@intel.com,
 linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 luiz.dentz@gmail.com, marcel@holtmann.org, ohad@bencohen.org,
 sean.wang@mediatek.com, gubbaven@codeaurora.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 11:55:51 +0000 you wrote:
> These issues were reported by Sashiko.
> 
> v1 => v2:
>  - Rebase onto latest next-20261207 (including bluetooth-next)
>  - Drop v1 patches 3 and 4 (superseded by commits ebdf7346596b and b8897792d795)
>  - Update disconnect_devices() to set entry->closing and cancel notify_peers work
>  - Collect Reviewed-by tag from Hans de Goede
> 
> [...]

Here is the summary with links:
  - [v2,1/8] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
    https://git.kernel.org/bluetooth/bluetooth-next/c/8f4202b321b0
  - [v2,2/8] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
    https://git.kernel.org/bluetooth/bluetooth-next/c/6e4c660e797f
  - [v2,3/8] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
    (no matching commit)
  - [v2,4/8] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
    https://git.kernel.org/bluetooth/bluetooth-next/c/f74e13288321
  - [v2,5/8] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
    https://git.kernel.org/bluetooth/bluetooth-next/c/82cff482ab11
  - [v2,6/8] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
    https://git.kernel.org/bluetooth/bluetooth-next/c/418b134d3f6f
  - [v2,7/8] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
    https://git.kernel.org/bluetooth/bluetooth-next/c/b0e9b26838bf
  - [v2,8/8] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
    https://git.kernel.org/bluetooth/bluetooth-next/c/560aa6a0ab9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


