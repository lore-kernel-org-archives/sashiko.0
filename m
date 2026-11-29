Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967569;
	b=TgR+0dEVe4clUQAi4EqTsX88sN7+s1/yoVDRQ9PlJ8kGGOfZOiZi3mCjTHSpoEDCWlLk
	 eec6/17j2+2J5Q4kMta+GkhmmDu0ihAZGomvHqwVGjUow2Dj7cHHLWyWDBxQLuYPity+n
	 c7ITX2kqLGplOtp1XNsYY1PYaER4EPpe0uhSx6UI62PY8IJydKTBaqkH7yBrt1IWZsyiW
	 ZTjD8S8PEkqmEvC+Qb+PzUEy0LnUlGPBumDdUW6bHEl1Z/kvHZovbsR0rS/tzNGVdSITf
	 855Bzg+oORAgw9JInwQkpnYeFIhAGGX+c1LkzmHXp1txzb+FvWvfk1yEM5WxUH3hqJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967569;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Q9u3e27C74wbry3bNm62OBlUEO+vuxZtSL4LuO1qJD4=;
	b=WU6dYgiG7Q/TjhR0/xrBBEGyGnAlq229hOCBMjsT3cbpxAXNatWkotAzLcL5LcBkv72f
	 ZIfYWiotwCGHXDcGCPd78heHTo9qs+bvG9dDpddWc7CUe8sKkQGafK4sj/6ZSKAXOs2EW
	 ijsKrdvdU7w8GnB3xu71kiafD5AujmyXo9Qt3pZjqOM4M8LxuroDvCYYj8hA3y3xVU2p/
	 ubJZuxFdGWRxGJrzd0yCDbPlVhVFCchQXjHy9X5WEUTKLFwacUXA0bBYc/0wozE1DKDOd
	 nlMMZO3py8wjozu/D1CgEMPmDhCo1YDzlFNRFkCwKhnJnxyRh4MZR8OlihXCYhGyHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="MAqqm/08";
	arc=none smtp.remote-ip=66.163.188.205
Received: from sonic311-24.consmr.mail.ne1.yahoo.com (sonic311-24.consmr.mail.ne1.yahoo.com [66.163.188.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB9F606A323
	for <sashiko@lists.linux.dev>; Sun, 29 Nov 2026 15:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB9F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=MAqqm/08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795967568; bh=Q9u3e27C74wbry3bNm62OBlUEO+vuxZtSL4LuO1qJD4=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=MAqqm/08h4lskKy+8REqnoFdKyPIXOt1PSXNZ5ir7k0jJw16Fh6a2dMGWmC9fZQDUVoAbBRWi9zQphEWDKACzFQoCu7gyU2ZBxAHOVWt6nhFm7OWi3CpPAEnd7t+aL7WViTqo9tfWD+D0CrINe3ivt4rxjS4CP6FLZrgpHjfM+5+Ws/1vaS2RRt8j2hFAEtz+/PLpXUtDwKX3+wEGa1pB+ml3bYHO5Cz4cKMtPLXCDDVACBoPZX6remv2wO8xDN0fkRyHnpvt5GjAC0oz1uHIesEaS/UpBVbActizajfkPfbf3NKFOnZcsWpfNcpkEOGXyVorZo3RXDaeb0cr5rYuA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795967568; bh=yx8pt2qnqd3s86EL8bC1qHNiq5WRKaniGFXoa+h4Kfl=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=bnvvndFzuvPW4ZOTquiPMHbzzYJYRWLmnzWtm5ocygGqDAhmRlLRbDglNJYPh8SN0AH928vj2nXANCcJpd2o2VXg/IhD4XCKYD8Nd9B2Lkm/d920VB3aNJRXk6RBIjoj5xZMid/Dli4s0cheHXa+zMxJoqdc6UsEI3JtS/+w3A8dVsPi4C/TJ6a30RREMZTE7ttdP0z7xrAVJIRU1bsFqWHNN77T6KSM/IFALIqeV5q3l+Grm+5pPTPfmCfI/xnIdRYw/NGj1QoIDWwU66MyFiuhnnpY+Nz9HnzQMHzQ0zGNSXbIY+wxX6j0Q7yqmwl78sPNwRTlGBtohIdCunMe1Q==
X-YMail-OSG: l0En34EVM1lxIzkWSNYbD5JKJcWnmJSXy6RDrM5Xje0Kd5O3jPSS3pQZIpWlaGR
 zHOI9ixtTZFEOdnR4ktDR1tws1r.lRtOcrtg68hPkCi.pCdky7DcBucLT_lENPU00gXR1hrUyv11
 jSpEGn7UJ4lX8Woji_5fjQIX9JXWU2YkopsFeHV5Y65ICIy8UPezhdWiBd5aKf1.JB7dVuvWEtO5
 2sTXo3T1XxDOfZEw_mTQgXCy9pyRnGeOghrvT4VFWTJiur29.ddTgbGcarHFtGiPnkCf2w3eFlYJ
 JgzDDsS5OgJ4FYotrFqugIHsImchsKVpRwtodaF7YeIZnctLISwG2Xf8JzF_XXMCOi03SrgaXkOn
 3cvBgn.SB4Z5walYryxyfhByZ3BdWisBoLC59C9Wonmo7G6_rL8Wk6kycKnflcXRptO0nX5xnqK7
 rMhRyHK4Y4d7MRFtsIPNT_.2dPZVNXl_rwaOo.FDasgTg_VLqCGZBEd.RDZp8wG6yoinRfOhKI0d
 TtI7NOeSHQ5dyDZUdq6ElLf6EQdtOMhGh86JKMM4sj1tzFWU8fSOR4EF2jHrmNgyhe_0dsV_ISjp
 vxUMO49UklLdeomR27w2QvtxqEMvPWGZoJNrDH0G_Qprwi1RwufZZDIIdqjqxwda3dB0ELcIY7I_
 edR7Y123bFgLfTkbHOFhaEH4R0bJmjXZ6o0tIXiesSeJnAu2A6qtdD6TsTLWRNf8A3I1NftM0TtK
 SwWL.Zy3a7wM8gscchkp4KibwCHS_VgObpe_dCelMAYm8ug7wbSMHvPziMObJJjdK.IF3fjDDRmT
 JI3yq9NO9mnhJBVo0aGcfv5YCy1QLRkwgDCiZg71oi4ElN48LnZDrbpSltpk6ceZeIs84XsjvrT1
 lQtN_.c4Zx3DaNx1kTxPkR_IK6DN29eH2zo5VQzI18dqd9jqoZqsVQffJrYYq9.qEsYb7DI2wsF1
 d9sMOy4eUxM3SrXIuRDvwYxeRbxSFyb3Vuwq80y8MsAeBqPiWUsk7laBwT3fnwOCdUaMLcSfX00R
 l1RtZTwm3QPW3AgAO6biW8sMiVKp2S3ucuh7Be798hsYvlyhL9N8ftxwJXKYFVPoBOSlyyDQGsly
 9OGMnrfUNzIPXTyr4kH0EiHCre_mlENiPijl8y8eNv_NSevvhHy5.pMPQZ5NTYTC26ecmiymXq4k
 3.GqOVchWtDLLh9d8o.iVND2YdREI_UE2zf4mdrEekkn02ACvVhnGaHej0YK5yCuqFNlb.pfcl6D
 vcoP6UYSwdWR.5XCWTUbvce_JoyTTK0OWR8ycXgblIds_1xl3lnASFnK_UegkqOLoHUuWDFSuhe3
 lbxvqkGeEqMweVbXHO3KSN67Hmm727fjp1YCVepvuSmhBhYKRy7ax_i.V2LkutfFmP_fHSfIH8RW
 b9JAnbzAWok4QOBnNbhCNRma2voAuptQaeNqEjAYq1nSSfUd06qG6DXnBxMOCBfXhnrMGH2oGJgC
 pStfjuMoRsEk9oxmvtavQSYHYHEv5gYy3A380TlWXakpDj2XWEW_Kqdk3.dmt_wlm3j3qhltXH_0
 KP0Wf8bwNmjhjLZDLdmHz.cC7fRlUXvuhX_reY5B4_jK5opSh7sBIFQPbbCji08RsYErfA6E4_AW
 0fKEB9dK5kl5xpgU39acFXh6FpsjiPr57sW.a8ydxyOQxV2ahH8mZvI_l1GLzhFfymlSKEoTJVfl
 wh4ABMkzECSw32F0.UqArP9emupPjONP3rB4lhh1BTdMAg0F5GMTapHWruwlOro1SCY7K0tdqRrE
 UoMrRqf2zscuwwqEcKetBEyJHNZbkVT.U6x6Ouejt29QccuotWFzSqWM94InmgkeIY32SyjAZsJL
 .of_x1Fec1EQnpbtkp_eiKjCUJTaSRr3blQ3S00hOOayxHKriZykRKXXX6C2CFxKM.gCmzaKjKZL
 oz8CdKDhd6Zm4dCdZ8QOZ_6uK3xp6M2dkOFcgv32e6ckM5Gk_IPRbKSCuaFta6.8xtaPosELnCpV
 bVKza0qPFYdeLr36goaBsgV0eAbVNYK_C5LXtvMrxtK3WIaomP911SP7u7oL11txJU9twrnRkI5v
 _cXa2iJ9r_YfFWK7CxgIEvxnnq9ktRgBkl1ENTReefRoXplLneUNAf1RrAg.EsP6kjf98tbfR5JN
 25Mm6sDdreGa8LXdKLMDywPQLrRZAMpipNsVHm2Ts0x5dsI2hFqMbP.BVnl1xFt8_X2NUY0SBnDT
 QsiZWHG0kl_yo_Byfu39wm2l6vYh9G_UHydHjEw3.GMvxBPRkBeJtJD262ZGGBEykF.z.kpAT_EM
 d93XX7e9lZusPG5yUjyWVoPfKgCWzi407NmokxDU4yQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e432a656-c285-4b1c-bb44-49b0c4ac5152
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:52:48 +0000
Received: by hermes--production-ir2-7c4859dc89-lptdq (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 796b9b33ede7e3870ab150569b94ec84;
          Sun, 29 Nov 2026 15:52:42 +0000 (UTC)
Message-ID: <b223f6f6-d210-42d4-a31f-604a9bbbbada@yahoo.com>
Date: Sun, 29 Nov 2026 16:52:40 +0100
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] netdev-ai Sashiko instance failing to fetch threads
 (Failed)
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: "kuba@kernel.org" <kuba@kernel.org>, netdev@vger.kernel.org,
 sashiko@lists.linux.dev
References: <90f997b8-9862-41f2-9577-f935fad75041.ref@yahoo.com>
 <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>
 <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 11/29/2026 4:56 AM, Stanislav Fomichev wrote:
> On 11/28, Mieczyslaw Nalewaj wrote:
>> Hi Jakub,
>>
>> It looks like the netdev-ai Sashiko instance (https://netdev-ai.bots.linux.dev/sashiko/) at linux.dev is currently failing to fetch incoming threads from the mailing list (while the main sashiko.dev instance is working fine).
>> All recent entries are stuck in the "Fetching thread ..." state and immediately end up with "0/0 Failed" (author: unknown).
>> Recent examples from today (2026-11-28):
>> • 20261128080700.3828378-1-kuniyu@google.com
>> • 20261128083639.1404522-1-yuyanghuang@google.com
>> • 20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org
>>
>> Could you take a look at the fetcher service / logs on netdev-ai?
> 
> Looks like lore is returning 403 due to missing user agent. I have
> fixed/patched and re-triggered all 80-ish failed series. Will check
> tomorrow to see if anything good came out of it.


https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129020508.70428-1-zhaogongyi%252540bytedance.com%40sashiko.local remains to be retried.
