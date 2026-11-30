Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068821;
	b=zWttAiXcRU2D4iqXNlKcyKOdg4Z9Kvi01J/bnoR6mHS4Atqt6fiOOWcRptbQZjRCgGjy
	 n6v2Fnc/DuadTKgCUnpBEunirabOE/v0JsIvi2RRxhp4z29vtIuhhlfQGWNNILv0MVest
	 decDZ4tPTZ9/46qBAajDUpLmlYVMNIYdxEUPWwVmkspmxN4hBn1L5TjTVyA8wyWPm1fSS
	 vpr8wURIj20dbsLDtYBM4Fhywn5fJZj/4Fmz4UJaG6u/sy5vDA0UsrzqTxEi7WqeK+CfR
	 U0ht/Sfm9X98q6a5wIUgHZstlZ00wq/XJ4F2ZnYhDNNwrID4HzTm2jDHANzOtEJo43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068821;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ed1TPXk/23uekycx6y3V3LpOCUNyJIEup6f/nMZmAIQ=;
	b=5P79HxyGcwU096HKmaQXJICXQ6jrjW2VCcLztWSMTCWSu6T9HcOv9QK3HzEVecuVtjRT
	 KdTlQL7OSSqhwlnu3HfqkAdHES6aKiDQ27nwxJ2DeGuWAopgyNc2gZwG1QYx0SxTA24dz
	 hU3Tg+crC/2Z8JQombsj2yB4FpgpegtP6QkdIO4lGqU0rG3XSrxU/sSLrFI3iVPIHMZ+2
	 ZOOydOhL+wwPDmWi8O/b3e0c0MyxTPsaBXDjLCz2MdaqDoLx8hFrJ9qVjPaak9vMZrzTg
	 zBhsrCTy0cZqJiMs3zJjcHBGkXZdwcADWuIdtKhKZwRKjJ3sY7FoDoZEMgC2iYZ95Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjfCujC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7E2606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 20:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjfCujC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006AA1F00A16;
	Mon, 30 Nov 2026 20:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068821;
	bh=Ed1TPXk/23uekycx6y3V3LpOCUNyJIEup6f/nMZmAIQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OjfCujC5/9uT6tmE8D/x3CLlYA4kyAiov58it8DbGbzJBUBX0b+wZQegfRcL82Oor
	 cTjVG9ft+iHVNxVE2dMoFS36kWcEn+K1qZ5wemSSSiRKlif7Sk/q+9Q9c9/jZ72llL
	 43UoY9DNzTphK47QUryinREcMEC0ybBR3vNbz6tTs1kkMbAO5HBaMfQAAarL6GDGWy
	 ZrBG20ZbxW/x/7iYHihvQqvL72U3nFIx4NPRChWTPcXjBWDh3ivtGVwz3s776pfi3u
	 4+zMAy1tVDuGSpPTjz+xdpbmQyYWul51DIRDS01uKKiwf73FRyir+/e2bcGKIx8mfw
	 iXM1EVcIRu/5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB87B39E8A71;
	Mon, 30 Nov 2026 20:00:20 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: btintel_pcie: Fix RX hdev publication race
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606881949.3991376.868806568356954733.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:19 +0000
References: <20261130142944.251379-1-kiran.k@intel.com>
In-Reply-To: <20261130142944.251379-1-kiran.k@intel.com>
To: Kiran K <kiran.k@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chethan.tumkur.narayan@intel.com,
 chandrashekar.devegowda@intel.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 30 Nov 2026 19:59:44 +0530 you wrote:
> hci_register_dev() queues hci_power_on without waiting for
> hdev->setup(), so setup can run before btintel_pcie_setup_hdev()
> returns and publishes data->hdev. Publish data->hdev at the start of
> hdev->setup(), when the hdev is fully registered, so the command/event
> exchange finds it. Publishing before registration would expose a
> partially initialised hdev to RX and the dump workers.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: btintel_pcie: Fix RX hdev publication race
    https://git.kernel.org/bluetooth/bluetooth-next/c/1d21ebf69810

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


