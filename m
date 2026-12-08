Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749210;
	b=dFppAlVXv54AxqevjVs5Tq6w5qukOWtRpW7kgIPysdPx/DoiaXsK6MBLD48p6MujyC1K
	 ZVkxWMr4QZFeAsXy2eCZX9OlZLKg6cb0Angg8cjf9HMRKCI49UBBsNAn9bLdt1fT9u4EJ
	 mRxip5QbmM15QKFe9yMB6fGzm4XMYH/tX57mAWGEHL1H4Q+lRqIRf3xJn4Nmo6cMSTjuO
	 Up0RcVhTf89ovnGofRSdbBeobebzcU7dX4HOYjNTpE8liyVmpNk9TUT7tG1sDxdXTCOf5
	 2ZqhgZ33uyGkV+0xxbw3VRIi2y3I321hGJNwy8HKXoZi6+iLXgOlQbbVsNu9Pi0/3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/hF9tWe00Dx+6m1fWySy41i7+/4xZ44MkOjxugo5b1c=;
	b=ARA1nNG1W5LgIUogFJsalV4xUZqJyVWFKfjnvIcqOXGVmVXENcOrHSgu4GhncqhuZE2N
	 o4xDP0Df4/Q9ho75uK2uXAfQ/S6WdYxGWm8gI32JNO9Xhop2ZOrKB7t3YXw9Y6D79tvSC
	 pG6R6ATH5eXwZ1T0/CuzgSCMxpOv5Z2m1xYOHGd9PT3F74ZrAkFpbRO+4GUG/2s6Zx+3X
	 wzlX+2sgJIhmjA8WVp9lqpGWW7fQgkkR6z/cb5nuG2dJG6JKZ0JlJah2vDRNAjcqyOWGS
	 2X/9bDWGrBAOzQANYaEYf+ngcjPsQOEk7utkOq/8IGXmM3pF7GSGcyv9G8X7JJEsYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jc9xV/3D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AA6606A31D;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc9xV/3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2789F1F0092B;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749210;
	bh=/hF9tWe00Dx+6m1fWySy41i7+/4xZ44MkOjxugo5b1c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jc9xV/3D05bdiqPCars20c2+xroAj+Qxlkl52AGULTJsj3m1dw0MrQeoexpIsQA2L
	 zZ1r/ZA6iYGyKuZD0XoBGW46u+Lqq6j8F7oaaflNxxE7DVexCRoMybRu5ryaf9fghZ
	 Fk/CX7bB8GlTPitCJ506IU8k4ArKqmmvvIRcWQd1HWvyptBhKrg8SmHRHQAwfcoX9w
	 laFW1yAi84Sx198l6Mu5hfqbDheo0DF9/ivvvoyeELejtGwpYclryMUVJxz48q1MNB
	 8bqiTuZxMpJ4ax1aVhGU3YeKuEr76zynvPBJoZvfvgr4/eKmJCI0xBO2yW31Z7i6Lc
	 aIfqvMWmsjmKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA713808236;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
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
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan
 and HCI drivers
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179674920864.1324336.17625329788436070135.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:08 +0000
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, pzalewski@thegoodpenguin.co.uk,
 abhishekpandit@chromium.org, alex.aring@gmail.com, brgl@kernel.org,
 chandrashekar.devegowda@intel.com, chris.lu@mediatek.com,
 glennrubenbakke@nordicsemi.no, johannes.goede@oss.qualcomm.com,
 tedd.an@intel.com, johan.hedberg@intel.com, jukka.rissanen@linux.intel.com,
 kiran.k@intel.com, linux-arm-msm@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org,
 ohad@bencohen.org, sean.wang@mediatek.com, gubbaven@codeaurora.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 15:48:21 +0000 you wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
> 
> [...]

Here is the summary with links:
  - [01/10] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
    https://git.kernel.org/bluetooth/bluetooth-next/c/8f4202b321b0
  - [02/10] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
    https://git.kernel.org/bluetooth/bluetooth-next/c/6e4c660e797f
  - [03/10] Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
    (no matching commit)
  - [04/10] Bluetooth: 6lowpan: Serialise device teardown with peer insertion
    (no matching commit)
  - [05/10] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
    (no matching commit)
  - [06/10] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
    https://git.kernel.org/bluetooth/bluetooth-next/c/f74e13288321
  - [07/10] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
    https://git.kernel.org/bluetooth/bluetooth-next/c/82cff482ab11
  - [08/10] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
    https://git.kernel.org/bluetooth/bluetooth-next/c/418b134d3f6f
  - [09/10] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
    https://git.kernel.org/bluetooth/bluetooth-next/c/b0e9b26838bf
  - [10/10] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
    https://git.kernel.org/bluetooth/bluetooth-next/c/560aa6a0ab9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


