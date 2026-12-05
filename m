Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506325;
	b=GP5JVMj0DyQ0er+tIH8OSNpsSUcsov6/U+nBbFkjtvirwsMAeY81Ul4USRn9tXAfDMlH
	 xAE4B2ww2oPqli6D0A6r2pukweIt6ozmGbFPLEy0VPU91wMo7tRk3dJd+S1YhA9DH+Vjx
	 x8IH5dOgzGivesvoLD2Y7Gfn2mqjCrXxgBu362WGZHHtdougMpmy+Z2A6eMbkuAr5OC3x
	 MsxRdY/4hfZv5U+Jq2vHotLwqitR/dYzfzeTLfHJHgJpebZ/y3kzmRADnt3QoWTaPQrIO
	 BFzJWmYZgP0UgCQpeNsCtCgKfiC6+GtVdXI+C7S9d4R68K+u6aKAKvD59yJWgQ1S9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lIZK85qVXxTfq3WY6gCfENp5lb6vd5A3jkwQK/qDIEk=;
	b=XC2EtamMHojgPCxoIMbBeRRBUhSderRWJfLXHlKa5ryz+7txafF3sFG7OJ0gUztgvOOD
	 /NMekSnyHZZfzZRMIejAqJ1HyTrgSix330CZBLooZj6XOyqjG5KKFgv+24Hwm4PKshbak
	 pnrGSoHh6DfN8hX+LFf4e5/Sbyxp/GiMJoLwmAYWsaQik0rQy8VywQKHeRt3PYjSFbpmA
	 YlnVD/geG+6xLfeCcZEyd2cmVUU9QPpztTz9Xv5BUpOO5kDDmvUxpThXO+EM/5vUTEXfH
	 3ZpK+siX7+j99lAx5/CLF/AZQIzuguIWKAejhuQUkXshAYsQCNsbtRnNFcPYyyriJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLsWtcaw;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB21E606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 21:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB21E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLsWtcaw
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-537548b811aso17506351cf.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 13:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506324; x=1797111124; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lIZK85qVXxTfq3WY6gCfENp5lb6vd5A3jkwQK/qDIEk=;
        b=pLsWtcawTrzjIKLS+NYs/nYM3LEJ3fyBDgs3ymwjdjl6B785Zsl7MykN8bprRw1k7e
         D/Nryo123PomkvL99XMYYkbs/c5r42ihDaf6yD7gg314OC9PPLY5Y8UVyeyOxZqlkUJw
         jWsWnCLd2EjkVZfdHCHglq4rkhsRIZ2oHuZ1h4TGChquWnnCYZKNllQHZYJ2CPVl1Nv6
         FhLAlJAeQQ3yZaat/XXKr6qkZI4Zesb/YweD3vd+5LYPQ0CTSdxuxAuPi6X/c36dTFiQ
         zn7D/SO8BUpDuqSU6JrvaHQd1IqWlULbg63r4PNyJoyvqC06aJzKvax7Qmv42Hx/tFFZ
         YJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506324; x=1797111124;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lIZK85qVXxTfq3WY6gCfENp5lb6vd5A3jkwQK/qDIEk=;
        b=BUhrtRlm2ODCZonXJWZmEBi3gPnOd2QnuNddsC1/lCv4p2j9DU8EipiMpYad9Q2zoS
         zt+UvU9tcDCN1v7F+rdGh1/RQ8aJCvIY1Fntku+grk6ZY6n4/cOhYve14lsniYhfALn7
         IMNklQoVfEkpdDREnBzJiAK9UsfoKhrttcaP/pm79Bw/0KVsaNbuknnfjL92MqOMJmjf
         7B+y21ROEQFV5ndtaVmi5NYCfWg5BEZHoICfXeulvI/3i4/kuNQJQHzfzpGoojaGFOXE
         PW43fYMbKWL+vIrHzYBAGpsB7RVyMrp4dZpvE7zmQV0GVx02yMsUjusfegPGBxpLdulr
         HqtQ==
X-Gm-Message-State: APuU4Z+kqgOG+FAR2UqyZ1tPRNjkoC9W6nzePw+udytxQVqHquDJZGmC
	bi1+qG6F9MQnK8IHDAxFtAGc1ZwDQLu1HahUIqGM+ym9y4K+qbO8qHyGrV9wJw==
X-Gm-Gg: AZFdTZdD4TLlts563tttfuDSQW/VILS6mNd8wtB36u/W1kNfsZmUdYVUX4GYj7UzF+k
	YRrx2+axBMZ7Z96EMxUBZpIllNIRy9s4kUsFB7Qei9mLhq/lKX0DibAGUM7F9SAX9i6RCcK9iBn
	FISbAXCspJt37JtJNecvZlKE+i/tT9RhxOQieT11ye8PBQvn/aB+lByUXeDSJQ+lFjRZzkmB9oj
	jh9ZpvPlcsYTt34dLZLj1SoZGg+P0YcPKcPukC+H7FQXMB+PEPxz5wZuQkAE0GgE8+FSj46SmOL
	uUPPl5vFXuMiu803TW0CM6uRGVIcis/Z2XZ24uqhKmAaFWEorUCoqaQ+z1PDwOr4tMD5NDbvZkU
	3rsCRc/Smb9PaZCHZHcsBpk/IlAMWlHcqMDpUpgvWiwxSFwyofli7smZf2i+sLUdzgnR1K/3u1m
	kNq7C30npOxj+Q/vCuH6cI1n39yVTlLNpOJy03QYLgZA350hx3I4eIZaU2vnkf8xA1+iddUnx3B
	hv2k+cYqN0qAuRFuMnysodCOLzQtfRd9pyFVkDW5BDTxAcVSXh5rCjqVB+tawhNY3YIE3M9gMdi
	iPlCa+ZsK1enf92wF8usFzYeK0wHt/S4zQ==
X-Received: by 2002:a05:622a:1f11:b0:54d:ac91:dbf8 with SMTP id d75a77b69052e-55e3896b23amr99456611cf.16.1796506323840;
        Sat, 05 Dec 2026 13:32:03 -0800 (PST)
Received: from [172.17.0.2] (ec2-52-200-10-122.compute-1.amazonaws.com. [52.200.10.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36621980sm52606091cf.5.2026.12.05.13.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:32:03 -0800 (PST)
Message-ID: <6b1482d3.26c3439b.360ff9.fe6b@mx.google.com>
Date: Sat, 05 Dec 2026 13:32:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1056520211383452366=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: [bluez] tools/test-runner: Fix termination of the emulator
In-Reply-To: <20261120-fix_kvm-v1-1-234e5043b516@oss.qualcomm.com>
References: <20261120-fix_kvm-v1-1-234e5043b516@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1056520211383452366==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [bluez] tools/test-runner: Fix termination of the emulator
   Pull Request: https://github.com/bluez/bluez/pull/2856
   Created:      2026-11-20 13:58:22+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1056520211383452366==--
