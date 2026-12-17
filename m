Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524408;
	b=ZLhUev8QQfG5Zx5u2v3WSSsO0iz5a80Dy6XxbBr7mn/UNOFRmxClX33hd6/w0EzeOcYl
	 X/tDV4usfi5zyCNVDIIOOP0cLI0JZItiCMQDSr209uY12H8TvxsBd9VYgEnJDn+hx2W0c
	 WUGPN8mZ+2lrsQMLgpzkwXKsRimGi5Ny6UmCBRUbTmV/7nTnrDSQRyGaGTAr6dQJY7k9d
	 Q3HAZqeC1vlrQfiI9rrmPTNvb8rEW8Gb613bZt7LK8h1mf4lk09SKrKsxP7icJaGL2CPb
	 NPUK7E46Bwp5yYY8JqRNm+jyH3+vttFRYu3INRsYgVEWdTpAkiEv8b3bhckCXwG52NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+EyThQfsPuYIQeS1Lj6evxiFns9KY5umIz3HnuAPdlk=;
	b=y1eE284WcY0D2PM/PZWtywyxl8hozl/QCvTn9N++Wq71eEtGJ1NqHfsgUV89j/IPPsB7
	 jk0ZJjhgTw470K0qIxUms8KkPrzk5j7GWfkCN6AGZCfabIfsU0VRTqD6ZwEoX2EKUK1kS
	 fr9HU0Ydh1nEZ7UwStJC8eT5+givJHM4XwQzVjH2+RvMrc4afZUVQUUtnohMRkNNnGnup
	 zTQHXGdg35cbryXKlX+YiGMRgI4giuGoTUGHIkJruivc1aYS8rNIbc6CU1r3SYZEAwE6w
	 KMVvnfzgzQrY/2V3i1VYo08Tzvii5KZaX/onfW+eRNRKaobmXN2Xk80q9iEpyDjQcRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gq/xJJhd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A093D606A681
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq/xJJhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3BD1F000DA;
	Thu, 17 Dec 2026 16:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524408;
	bh=+EyThQfsPuYIQeS1Lj6evxiFns9KY5umIz3HnuAPdlk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gq/xJJhdU7DcH3Hk+wewAg5704oT/Y9tP+w9RWopPQSUrmLA4Fg2JAtIlZVF2jswz
	 R9WDFREFpL7Mxjj/a5c6u/AQSawEXpqeNCndBaTLVsCs+CfgsB4ffhU5AA2VsFCCgk
	 H7cjXiQH1+wkzQNyt13YVZWJ1vSJjpF3OUWqN1olBe121FPIDL2U3F8RIMvQvsx6h5
	 RvTYC8wGwNyZuKTWaadyC+hRRjtc3JZg1GNHa+LpgYhUqRtH3WoDvjYJnGaWd22QPj
	 j3oHEg2C50rMimDZM1Ie8g5Yc5Jmc9oN7LJG8wFewVKpU/zuW58NgNaljApT6/H3Ot
	 LUn0KjiDjZ/KQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AF9380823D;
	Thu, 17 Dec 2026 16:20:08 +0000 (UTC)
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
Subject: Re: [PATCH v27 1/4] Bluetooth: hci_sync: Wait for RX submissions on
 failed open
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179752440673.63488.5727719476460865625.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:20:06 +0000
References: <20261216155858.102529-1-luiz.dentz@gmail.com>
In-Reply-To: <20261216155858.102529-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 16 Dec 2026 10:58:55 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> A driver can pass the HCI_INIT check in hci_recv_frame() just before
> initialization fails. If it queues a Hardware Error event after the
> failed open has flushed rx_work, the subsequent purge of rx_q can
> silently discard the event and prevent recovery.
> 
> [...]

Here is the summary with links:
  - [v27,1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
    (no matching commit)
  - [v27,2/4] Bluetooth: btintel_pcie: Fix recovery from a failed reset
    (no matching commit)
  - [v27,3/4] Bluetooth: btintel: Add TOP silent reset hooks
    https://git.kernel.org/bluetooth/bluetooth-next/c/e2f15cb01d5e
  - [v27,4/4] Bluetooth: btintel_pcie: Add TOP silent reset support
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


