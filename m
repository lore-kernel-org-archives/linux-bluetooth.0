Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075868;
	b=DjPaJ2kePzJXIdbwlmguj67QtxjDhtJc+rcejhSSu1d5cvtAsBmmo2CNcBLeNr8NlvQU
	 f3xTE8JeH3oS+n25B0AVaQ09/MQBvTSVbWkfNaMn3mlnrDvDNuNtcxsqiUpXgY5DlGjIV
	 vXHNh4qiac3p/j/x3TDukQUHZEFVRlc4jNwZM4NylYwdGO25fn7LrIogpBq9Imv1H8Fri
	 qyrMIR1XAuR72AHVjgT9js9jAmYyLP0d6Wqa/pi9G8G478G4obTZd6kQl5fzogQkY0YLC
	 uPrzTISZdUYREsGmUptYmGJqos4jUiNAZzMqbfOwC56L3fMgM53WLzFvYZwrToX4C8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075868;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=kzgrehmW1LtGhYbhi2tJM9NJINsVK2j9lFcNqmZd5Eo=;
	b=hokVolgxeEZGpzK3Jx+zB8FWuInRiIUd1B9Q4celpecrt0unFVcmFjjbFS2O2v0acxaU
	 sROSJ8LHhs3bsywnIJ3nGmo2P/i2ZYsJinpaytLRMDrFdBGAXwkTSSXMTlVwyBgRI/SuN
	 WLZFS6zxLQJcr/qRbAqUOGpryGDhmCK3x+OzoRrJ3ySAPh7RxL64w8/77jIDIa7tvVFj1
	 BDq2WbOQpbNAyaXbZL4IWkqTHYu7xjTXMg12LSIu5aQ56gIX9jKSHuAR2gLEnMBgseIMl
	 rkfXil+A0UEzTmAipphcFyRxaragsMtiB7skSsLtFJZIubIpv7vJjBN/MTnKNSS9xZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=gPO8Mlps;
	arc=none smtp.remote-ip=57.103.88.16
Received: from outbound.ci.icloud.com (ci-2007b-snip4-3.eps.apple.com [57.103.88.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A419606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=gPO8Mlps
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-9 (Postfix) with ESMTPS id 633F218001A1
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:04 +0000 (UTC)
X-ICL-RepId: 01a2a5ac-5487-7f85-b78c-6b0b2946d1df
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1798075865; x=1829611865; bh=kzgrehmW1LtGhYbhi2tJM9NJINsVK2j9lFcNqmZd5Eo=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=gPO8MlpsO8ssuwIpZrurdF82MmU81HF818cXS290MGovRtTO6oxS9S05URR/N21nLmI1X1j3WCC99GGAPJXYLjvJOJRB/j5z7gARBCSO0ZQoDLwCFHbAP1RM/FgjMoV33/LdUpzGGQFgm7jMqwUJmldIwsa/T2Pj7GswIGXlOgmgfsHrVdttDJ/CdnUAP2g/TGMl/SLEVMNx+cVi3FtfUbJ3suDvakWOpNazOBkihCoIjvGjf5N3LUw5HUQ8mhRlormG/rVYBddKagSAxdLMKGiMCd+kEH1zlKmt3Q9umAeplrxA9bea4+kyyKf7USuCGjfPYhaYutT43jUA3SdP/Q==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-9 (Postfix) with ESMTPSA id 3B4D8180018E
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:03 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 0/3] Preserve AVRCP across A2DP role changes
Date: Thu, 24 Dec 2026 02:30:42 +0100
Message-ID:
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
In-Reply-To: <cover.1797012617.git.soy@txemaleon.com>
References:
 <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
 <cover.1797012617.git.soy@txemaleon.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Info-Out: v=2.4 cv=BIQmP1QG c=1 sm=1 tr=0 ts=6b2c75d8
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=Bc6LmqrmB8N_K1Tx2KBV:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8
 a=dz05pbrEA_hW7FnBvFMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: rpOpEZh3fVjBaugsiMv-DehaTrl9iylC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX4vbOgFyHeSgt
 ISgis53+IhbjTgbpNO6Th6+n904bPri4KtUeNfOn15fdwILBt3m5L/cyBkdaa5AU4n3phz/xL3m
 oNflAyrfM3kVhjiMxXEnbX7BGAPuukUBn7azwG7diXTp1cJ7ystjJXN18kjqNP+jce0bhV+aQvI
 ZL3OSQwthhmNcr7Q17kjW7Np+oWuVqC78R7k5XsUy3QmN0u70JuHo/balRPYWmxCvJRRPQsZfKx
 CkGOE2c3QwxnFj7L0Ki/9aPYtIOBKFTUG4glGFNNsLJOesnFnBzuyJzG1MMfIguWKqk3B1YD4sw
 In/ScQQ8PHD8KRuMpcgNCvSif7GeGp8nOdY6JfzxcV9lwLUMlvLbRqvQy8SrJA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX+pcKPhHMxcoX
 XZxYSIA+F7JN2y0PTD92WbtjXu7F/6ZZ5MQlBjvN7GE3spVmhUXrX/QHDJgOtjrp+zsY7uCc8za
 3S5ze9WkHq5CGW9fe2XiQQou5lkDraM=
X-Proofpoint-ORIG-GUID: rpOpEZh3fVjBaugsiMv-DehaTrl9iylC
X-JNJ: AAAAAAABTuRUWf8fbbFu0Cawd+Hj7kS8odMxtp5qNFvxrvyg3bbzDe85wDFnpw5/BHIcLa
 gjQq515G5nrmF49O1+mHsvu7PoodH66suFLJUMhItFhjfqdY+rIv5LO08LmijqgZD7Tc/Y
 GAwvHuiPMKxr8ei+gmvq8KeEWEZ0iXz8G566J97yErm/xUe+2uGhqvNoaeaz1CW23oStE/
 /TCA+jcCzfk1mTjslyEaBFA/8rVX2m2i/PSTi26aRlNhLaAK14Ieo/Yb/iYvpiQb3hmh8u
 aRFNAlapF1UMuVRft7HKkNB5U02X8iUhuJnft+Afib7c56r5H8EJZ/0fesHcvFaNQIwMxk
 IJwFkKIX/FhEQUlcVpW8uowsjm/TccVBIUQhd+G1RJ4GXjOtYdFb7DERLKM/y4otWHXaTG
 B53/FIS9AEv55FYF3YZDp8ix4FsM9wzcfVUvlRP5zF4yANC08xuK6lVoVv9PnK17NLS+CK
 9L1ZlX20Z2V4SV4C+Vq2OlLkhLgePaLYh96rngnkNenmTFkaUEd064xgTpm2cTErm1dR/u
 y57eWnaKfclH0f4AOCpCROwED7M8HOelDc4kusVGQu1Sji7zPXOnumZlFCL8TC3QhFQsiJ
 xJn10hWSDIBCro/x4b7nC5Ch12t/gNJ8a84VmLq8vvyDOQyRIcuAgyaFdyxVVFoVRSqKeC
 ZSzDhQ1YThNKq6r1o/lYHs2kvAej08Qj6Ds2m1+dUcCtjADbnzy5qpKoj5JeSs2g4YInFy
 kFnaNMplQgU1A09CfAOazcC544W6F9QPHBPNfd/+VfQN+II8oFPPIi0IHWqHv+cR9seDqi
 hPrjTGsGuCUlVoYeTKYmWIPcFfLV2mEdFuXh7iwFUh0bR7jGiR89kWx+PwcdOutogpbsI1
 1n7pyPP8DKrrFP8/axbMumvxZLK0ovbJpAF2xoPiY+yzSVNh+Cm2C1Iws3BXJSqkb/3AY4
 5o4/WCoKV9PbiqFkthtg54WlnE3bl6HQrfvw4Yn0v9QeRWN8h78gfjPEVg9UvKy5WLLXPZ
 gWyb0PVcFt0nM8W7ufKbH+xoGSlCuIPHr78icPIxXSPqZZR3IQWvLitanqzOFr5ML/9zDf
 oC/mOzyK+cYcjgO4hT4zNy7Ex3ElZmZ1Q96KEDKuR1yGUPVVNzheHqpE0Tmf7TiUX+lw9Z
 Cgd/8gzqb7sELrS/h6HKx5loWmOShZ3T00nIhY+Gxvjw==

Hi Luiz,

This series fixes loss of desktop volume control when the reverse A2DP
connection fails while the other role is still connected. Both AVRCP
roles share AVCTP, so tearing down either can affect the active stream.

Link: https://github.com/bluez/bluez/issues/2994
Previous series: https://patchwork.kernel.org/series/1240337/

Changes since v3:
- Check each AVRCP service state directly on session loss.
- Keep a pending A2DP setup when an abort belongs to another stream.
  Without this, rejecting a retry after removing the first endpoint
  can leave AVRCP connected with no audio transport, in either order.
- Simplify the release checks, preserve pending retries and avoid
  creating policy state during service removal. Rework the comments
  flagged in the GitHub review.

I tested v4 on fc302ab6774c with bluetooth-next 4b4236a85. All 43
unit tests and 131 functional tests in the CI selection passed locally.
I also ran 29 additional virtual-device tests, including volume control
and teardown with only one AVRCP role. All passed.

One intermittent LE Audio failure is worth noting. The full run passed
test_bass_past_earbuds_transport_acquire, but isolated runs reproduced
"Failed to acquire: org.bluez.Error.Failed" with unmodified BlueZ,
v3 and v4. With the same test harness and kernel, I saw that error
once in three runs on fc302ab6774c, twice in three on v3 and once in
three on v4. A separate v4 run raised a remote test error. These small
samples do not establish whether the failure rate changed.

Thanks,
Txema
