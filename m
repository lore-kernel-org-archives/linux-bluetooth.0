Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879298;
	b=SAPk3cg1qOPRzDiX+4MY/q5PkhKRTPUa27K0oITd64MxorkXcVvQRS/lEciK0Kfxjnw8
	 C4rbWt4ma4L5zr2Z3+Eb+B7siU6dKsttqJjjSmqzRByQQE5dORYNpN4H8781IqFUJeWBt
	 1JbC7yPIN1q898py9TIUeHm0NHkECsAus7i64osiq6kDRKHXtoqhPEs6dhPsW6pZJSSAM
	 mNywkeUoDW4lLRh1rlaiN5h80NVgf0iLWG3pDA+PRrs572nG5Y/jE4bejtqILcBGu9dd/
	 VQmMKnH32q/lHSbiOFSyCTezUqMmyJpoOyr4gALvzpclI8uOSN2zkTP/CkvG1dVQtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cMUr/F6joIfCniBZ3oCSx3jis9JrXiNWgtnXSbununc=;
	b=L/Z+gQUhNFu4hPcxkINzD3MlC9ITJtZhl8Iagg4C3IWVH8u6umzxF5zZ02oXg0X0G3C6
	 StL8Nd5TUJFb+uMWbiEUPpzLUdFW+/Ipbx618dpeXkTPhgtwZE3H+VBZgAdvtLQf50K7l
	 CQ21l4sItkDPxfC0tqq2Fbj67BYLjGSnmjdN9++BNkUmOQN0DpemFOsJ+30aCDEED/3dI
	 mKAOAL9XRBfeBDl76Py8uvnwDZ/MOV1oKtEsGIRfWOEUB9x5SM152kJUM3kVrPZgZ5ViK
	 xjNdhkm9kq2lqyQoHj1gDefK69fkiIs0ekdLnIQNxx8IKIqsV4q1WhFATf55Mc6zEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+tIO4Bq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BAC606A68B;
	Mon, 21 Dec 2026 18:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+tIO4Bq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E621F000DA;
	Mon, 21 Dec 2026 18:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879298;
	bh=cMUr/F6joIfCniBZ3oCSx3jis9JrXiNWgtnXSbununc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O+tIO4Bq2LtPDPo+1eg4TjtE4AniJGFeyRJjHwMtedTPC25i8Lf/lqQwnPlDR/P3k
	 +F/ymNVdWOwZrq2eNMl4L0DC66KQMVNUEs467hEQ0DkNdyg4PkcWkAQkfJFE+esGvm
	 5AdPhJvhFv9Rj9K20SDnWBVkTdLVcsxWgzQUtR6fW6Bg3cbb3e62z3z0AVvbDDHQm2
	 jTL/NgJr/KR/O7XZkNxd4OjdLvmUatf/zf8cVmpktNjRD6a5Kz6yYiG78RAYoPQCrc
	 V83CzfjJSH3wcHv5WpWHKkUPPzfDtSeFtCxSDiWcUwpaaTrJAH++fXqSszn4B60MD9
	 bLZYaLw7zlUcw==
Date: Mon, 21 Dec 2026 11:54:53 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: torvalds@linux-foundation.org, pabeni@redhat.com, willemb@google.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Subject: Re: [GIT PULL] Networking for v7.5
Message-ID: <20261221185453.GA3464525@ax162>
References: <20261220222308.3384451-1-kuba@kernel.org>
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
In-Reply-To: <20261220222308.3384451-1-kuba@kernel.org>

On Sun, Dec 20, 2026 at 02:23:08PM -0800, Jakub Kicinski wrote:
> Bluetooth
> ---------
>  - Driver changes:
>    - Intel:
>      - add YoYo debug support
...
> Kiran K (13):
>       Bluetooth: btintel_pcie: Serialize MAC access requests

This patch has been breaking context analysis (i.e., clang-23+) builds
for almost a month now, it is still broken at the HEAD of this pull
request:

  drivers/bluetooth/btintel_pcie.c:1202:12: error: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
   1202 |                 for (i = 0; i < config_set->num_pairs; i++) {
        |                          ^
  drivers/bluetooth/btintel_pcie.c:1187:4: note: mutex acquired here
   1187 |                         mutex_lock(&data->mac_access_lock);
        |                         ^
  include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
    193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
        |                          ^
  drivers/bluetooth/btintel_pcie.c:1260:4: error: releasing mutex 'data->mac_access_lock' that was not held [-Werror,-Wthread-safety-analysis]
   1260 |                         mutex_unlock(&data->mac_access_lock);
        |                         ^
  2 errors generated.

A fix has been sitting on the mailing list for some time but it has not
been picked up (and there has been no response to my pings):

  https://lore.kernel.org/20261126000439.318058-1-rosenp@gmail.com/
  https://lore.kernel.org/20261213211710.GA3792926@ax162/

Can it be applied directly to net so that this gets cleared up in a
future update (or addressed in some other way)?

-- 
Cheers,
Nathan
