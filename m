Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233807;
	b=AaiKAHrDGfjRK8XZ/+d0gnF/Xg/cwZCqANlYkgciqjVjvebwwvK+PCtpjnIvb3x0xCYk
	 9hu+J0be6cqUvOegby3KYaasHu9wrFWPLvXiT0PhT5iyGRoAiPINvoEQaSh5Mdg7zKi8q
	 PF2KC9aZjv7N77pSTfvcHj+3jMV5VeH2gLOOcpWVDZWBpNyhTvdHicpo59e9wsc0c4deN
	 2AVqSg2auB8ozsSBkkKDiAKNQFTCgJbfapaFxs4PsPlj7N3qsbzwO4JK2+4FMnsuDfpk5
	 dXRNvb9TSLR+HRoMTwjbtd+8W2Zq15SC0s09wTHDB1ONN74FSoBmfFhJjGTyz4sC12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pXMEptBKrfC+vfLwXocXt734WQ/51jDjWfNRalC7pQU=;
	b=hzGR1OSMGPf3rhp7l97dlu0wFyYrztIwLl95G6zuhAG3YKkjr3qQMtEYPaxi246VXgWP
	 HUHKWmT27WdXEL+LdDnl9fOB9mSvmw7ZMR6F2qpXBnBQwKtJApswXqe9/anvOe4ECcYPZ
	 M51AMDq4SfqQccUFyH3CncPrd9ARjn8uNWKWKa8Vx6qA5BONioG4CzS9Drl5gYrxdCwkp
	 qvTSfTqsS8kkNQL3a/wqC0HgMiT6dQ7lSDjnQx+ADENqB5C1EqGxCR/eHNh48xQ/siuU6
	 rQ847/2jLeksCPI5lOlTuL8mxtPeP+c+6IWCLCakI9ZZES+qSh66ElAOzR5XIYE4uQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HltYlvkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FEF606A322;
	Wed,  2 Dec 2026 17:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HltYlvkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E1D1F00893;
	Wed,  2 Dec 2026 17:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233807;
	bh=pXMEptBKrfC+vfLwXocXt734WQ/51jDjWfNRalC7pQU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HltYlvkUp1rayqCdJ9tl8EsdDTP5E/Pwy87OQda1+IFd1ycJmiy2XqvR/2EHS5WYy
	 cuk9kWbB8MLRlvVy/RNzviwQ1a97/bxi16LhhGY5mmg/OwNOm6IgiQunNj4jrz9Ma5
	 EfK018rtXlf5eK9hciF5X3VPrC4uWd/tyyAe3Km/YUe81+fz8kw6c02CCAIGz8aDIw
	 BxBH+YBwqZJUfpbvxZ20j0xKvcHnd8wpajdLVktG5GyTFEV9DIcelP2OPTp3w1Oom9
	 xjObEJOI5snWRqX1xcWnPBbihZ5j6PDq0iNBZx8tn+ZkgDtzhrxMkQ3c+iqwcc0OpH
	 Wvp3PgAXuAJ8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9A43808236;
	Wed,  2 Dec 2026 17:50:06 +0000 (UTC)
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
Subject: Re: [PATCH v2 1/3] Bluetooth: btintel_pcie: Add yoyo configuration
 for
 trigger tlv
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179623380575.2098082.7121855335681830045.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 17:50:05 +0000
References: <20261202113103.69237-1-ajay.k.v@intel.com>
In-Reply-To: <20261202113103.69237-1-ajay.k.v@intel.com>
To: Ajay KV <ajay.k.v@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com,
 kiran.k@intel.com, linux-kernel@vger.kernel.org, luiz.dentz@gmail.com,
 marcel@holtmann.org, stable@vger.kernel.org,
 chethan.tumkur.narayan@intel.com, lakshmipathi.k@intel.com

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  2 Dec 2026 13:31:01 +0200 you wrote:
> This patch enables TLV-based debug configuration for Trigger TLV
> Type.
> 
> A Trigger TLV binds a timepoint to a 64-bit bitmask of debug region
> IDs. It collects nothing by itself: it records which regions a dump
> should contain when the matching timepoint is reached. Looking the
> trigger up and acting on its region mask is done by a later patch.
> 
> [...]

Here is the summary with links:
  - [v2,1/3] Bluetooth: btintel_pcie: Add yoyo configuration for trigger tlv
    https://git.kernel.org/bluetooth/bluetooth-next/c/2380d118c38e
  - [v2,2/3] Bluetooth: btintel_pcie: Collect dump regions from yoyo region TLVs
    https://git.kernel.org/bluetooth/bluetooth-next/c/b7e5315f30f0
  - [v2,3/3] Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints
    https://git.kernel.org/bluetooth/bluetooth-next/c/738af1958d2e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


